# Briefing Escopo 1 – Clima e alertas (für Claude Code)

## Zuerst lesen
Bevor du irgendetwas baust, lies im Repository:
1. `README.md`
2. `docs/escopos.md` (Abschnitt Escopo 1 und die allgemeinen Regeln)
3. `db/schema.rb` und `db/seeds.rb`
4. `app/models/forecast.rb`, `alert.rb`, `neighborhood.rb`
5. `app/services/alert_notifier.rb`

Fasse Philipp danach auf Deutsch in einfachen Worten zusammen, welche Tabellen und Spalten es für Vorhersagen, Warnungen und Viertel schon gibt. Vergleiche das mit den Entscheidungen unten und sag ihm, was fehlt oder abweicht. **Ändere keine gemeinsamen Dateien und lege keine Migration an, bevor Philipp zugestimmt hat**, denn diese Dateien gehören dem ganzen Team.

## Regeln für die Zusammenarbeit
- Philipp programmiert zum ersten Mal mit Rails und GitHub. Sprich **Deutsch** mit ihm und erkläre jeden Schritt einfach: was passiert, woher die Daten kommen, wohin sie gehen.
- Code, Kommentare und Texte in der App: wie im restlichen Projekt (Englisch für Code, Portugiesisch für Texte, die Nutzer sehen).
- Arbeite die **Bauschritte einzeln** ab. Nach jedem Schritt: anhalten, sagen, wie Philipp testet und was er sehen soll. Erst nach seinem OK weiter.
- Halte dich an `docs/escopos.md`: nur die Escopo-1-Dateien bearbeiten. Änderungen an gemeinsamen Dateien (`forecast.rb`, `alert.rb`, `neighborhood.rb`, `alert_notifier.rb`, `routes.rb`, `seeds.rb`, Layout) nur nach Absprache. Formuliere Philipp dann eine kurze Nachricht auf Portugiesisch, die er ans Team schicken kann.
- Keine Schlüssel ins Repository. Open-Meteo braucht keinen Schlüssel.
- Nach jedem fertigen Schritt auf Philipps Wunsch committen und pushen, mit kurzer Erklärung, was dabei passiert.

## Datenfluss
```
Open-Meteo (kostenlos, kein Schlüssel)
   │  bin/rails forecasts:update (regelmäßig)
   ▼
OpenMeteoClient   → holt 7 Tage pro Viertel
ForecastUpdater   → speichert/aktualisiert Forecasts, berechnet die Stufe
AlertCreator      → legt Alerts an, ruft AlertNotifier.call(alert) auf
   ▼
PostgreSQL (Forecast, Alert, Neighborhood)
   ├─► Escopo 2: Kalender und Tagesbericht lesen Forecasts
   └─► Escopo 6: AlertNotifier verschickt die Push-Nachricht
```

## Open-Meteo
```
GET https://api.open-meteo.com/v1/forecast
  ?latitude=<lat>&longitude=<lon>
  &daily=precipitation_sum,precipitation_probability_max,temperature_2m_min,temperature_2m_max,wind_speed_10m_max
  &timezone=America/Sao_Paulo
  &forecast_days=7
```
Jede Position in `daily` ist ein Tag. Ordne die Werte den vorhandenen Spalten von `forecasts` zu. Fehlt eine Spalte, schlage Philipp vor, was ergänzt werden müsste (siehe Regeln oben).
Lizenz CC-BY 4.0: In der App muss „Dados meteorológicos: Open-Meteo.com“ stehen. Das ist ein Hinweis an Escopo 2.

## Stufen und Grenzwerte (an einer einzigen Stelle definieren, z. B. als Konstanten)
| Stufe     | Regen (Tagessumme) | Höchsttemperatur |
|-----------|--------------------|------------------|
| `normal`  | < 15 mm            | < 32 °C          |
| `atencao` | ≥ 15 mm            | ≥ 32 °C          |
| `alerta`  | ≥ 30 mm            | > 35 °C          |
- Ein Tag bekommt die höchste zutreffende Stufe. Fehlende Werte zählen als unauffällig.
- Escopo 2 braucht die Stufe pro Tag für die Farbe im Kalender. Am besten wird sie direkt am Forecast gespeichert. Falls das Modell schon ein Feld dafür hat, nutze dieses.
- Ein Alert wird nur bei der Stufe `alerta` angelegt: Regen ≥ 30 mm → Typ Regen, über 35 °C → Typ Hitze. Das gilt für alle 7 Tage.
- **Keine doppelten Alerts:** Gibt es für Viertel + Tag + Typ schon einen, keinen neuen anlegen und `AlertNotifier` nicht erneut aufrufen.
- Forecasts werden **aktualisiert, nicht dupliziert** (ein Datensatz pro Viertel und Tag).

## Viertel
Die Seeds enthalten schon 5 Viertel in Rio. Prüfe, ob die Rocinha dabei ist und ob es ein Viertel weit weg im Inland gibt (Idee: Vila Kennedy in Bangu, ca. −22,858 / −43,487, damit man unterschiedliches Wetter sieht). Wenn nicht, schlage Philipp das vor, ändere `seeds.rb` aber nicht ohne Absprache.

## Fehlerfall (Szenario 1.4)
Antwortet Open-Meteo nicht (Timeout ca. 15 s) oder mit Fehler: nichts überschreiben, die alten Forecasts bleiben stehen. Die App zeigt „atualizada às HH:MM“ anhand des Zeitstempels der letzten erfolgreichen Aktualisierung (`updated_at` des Forecasts oder ein vorhandenes Feld). Die Task stürzt nicht ab, sondern gibt eine verständliche Meldung aus.

## Modo demo (Szenario 1.5, `DemoController`)
- Nur für Admins.
- **Aktivieren:** Für morgen im Demo-Viertel (Rocinha) eine Sturm-Vorhersage speichern (z. B. 80 mm, 95 %), Stufe `alerta`, Alert anlegen und `AlertNotifier` aufrufen.
- **Zurücksetzen:** Demo-Daten wieder entfernen und die echte Vorhersage neu holen.
- Klären, wie Demo-Daten erkennbar sind (z. B. ein Feld, oder einfach Zurücksetzen über die Task). Ein normaler Lauf von `forecasts:update` soll den Demo-Sturm während der Präsentation nicht überschreiben.

## Kontrollseite für Philipp
Philipp will während der Entwicklung und bei der Präsentation sehen, was passiert. Eine einfache Admin-Seite reicht:
- Zeitpunkt der letzten Aktualisierung und ob sie geklappt hat
- Forecasts der nächsten 7 Tage pro Viertel, nach Stufe eingefärbt
- Liste der Alerts
- Knöpfe: „Atualizar agora“, „Modo demo“, „Resetar demo“
Schlage vor, wo sie hingehört (z. B. die Admin-Seiten, die `docs/escopos.md` schon Escopo 1 zuordnet). Die Statistik „histórico de alertas“ (Extra 1.6) ist **nicht freigegeben**, die bitte nicht bauen.

## Regelmäßiger Lauf
Mit Philipp klären, wo die App laufen soll (lokal für die Demo oder auf einem Server). Für die Demo reicht es, `bin/rails forecasts:update` von Hand oder über den Knopf zu starten. Einen echten Zeitplan (alle 3 Stunden) erst einrichten, wenn klar ist, wo die App läuft.

## Bauschritte
0. **Setup prüfen:** README-Setup auf Philipps Windows-Rechner (README empfiehlt WSL). `bin/setup`, `bin/rails s`, App unter localhost:3000 öffnen. *Test:* Startseite lädt, Login mit dem Admin aus den Seeds klappt.
1. **Lesen und zusammenfassen** (siehe „Zuerst lesen“). *Test:* Philipp versteht, welche Tabellen es gibt.
2. **Nur Open-Meteo abrufen:** `OpenMeteoClient` plus ein kurzer Aufruf in `bin/rails console`, der die 7 Tage für die Rocinha anzeigt, noch ohne Speichern. *Test:* Philipp sieht echte Wetterwerte.
3. **Stufen berechnen** plus Tests (10 mm/28 °C → normal, 20 mm → atencao, 33 °C → atencao, 30 mm → alerta, 35 °C → atencao, 35,1 °C → alerta, fehlende Werte → normal). *Test:* Tests grün.
4. **Speichern:** `ForecastUpdater` und Task `forecasts:update`. *Test:* Task laufen lassen, in der Konsole sieht man die Forecasts. Zweiter Lauf erzeugt keine Duplikate.
5. **Alerts:** `AlertCreator` inklusive Aufruf von `AlertNotifier`. *Test:* Bei einem Alert-Tag entsteht genau ein Alert, auch nach mehreren Läufen.
6. **Ausfall testen (1.4):** z. B. mit falscher URL. *Test:* kein Absturz, alte Daten bleiben.
7. **Kontrollseite.** *Test:* Seite zeigt alles, „Atualizar agora“ funktioniert.
8. **Modo demo (1.5).** *Test:* Aktivieren → Rocinha morgen rot und neuer Alert. Zurücksetzen → echte Werte.
9. **Abnahme:** Szenarien 1.1–1.5 gemeinsam durchgehen.

## Abnahmeszenarien (vom Team freigegeben)
- **1.1** Viertel mit Koordinaten → Task läuft → 7-Tage-Vorhersage gespeichert.
- **1.2** Regen morgen über dem Grenzwert → Regen-Alert angelegt, `AlertNotifier` aufgerufen.
- **1.3** Höchsttemperatur über 35 °C → Hitze-Alert für Viertel und Tag.
- **1.4** Open-Meteo antwortet nicht → letzte Vorhersage bleibt, „atualizada às HH:MM“.
- **1.5** Admin aktiviert den Demo-Modus → Sturm für morgen im Demo-Viertel plus Alert.
