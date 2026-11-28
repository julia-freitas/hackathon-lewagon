# Pessoa 1: limites de chuva, calor e vento, definidos só aqui.
# Usa os níveis que já existem em Forecast::LEVELS:
#   verde    = normal
#   amarelo  = atenção  (chuva >= 15 mm, máxima >= 32 °C ou vento >= 40 km/h)
#   vermelho = alerta   (chuva >= 30 mm, máxima > 35 °C ou vento >= 60 km/h)
# Vento: valores iniciais inspirados nas faixas do INMET (40–60 km/h perigo potencial,
# acima de 60 km/h perigo). O time ainda precisa confirmar.
# Valores faltando (nil) contam como tranquilos.
class WeatherLevel
  RAIN_ATTENTION_MM = 15
  RAIN_ALERT_MM = 30
  HEAT_ATTENTION_C = 32
  HEAT_ALERT_C = 35 # alerta só ACIMA de 35 °C
  WIND_ATTENTION_KMH = 40
  WIND_ALERT_KMH = 60

  def self.rain_alert?(rain_mm)
    rain_mm.present? && rain_mm >= RAIN_ALERT_MM
  end

  def self.heat_alert?(temp_max)
    temp_max.present? && temp_max > HEAT_ALERT_C
  end

  def self.wind_alert?(wind_kmh)
    wind_kmh.present? && wind_kmh >= WIND_ALERT_KMH
  end

  def self.for(rain_mm:, temp_max:, wind_kmh: nil)
    return "vermelho" if rain_alert?(rain_mm) || heat_alert?(temp_max) || wind_alert?(wind_kmh)
    return "amarelo" if attention?(rain_mm, RAIN_ATTENTION_MM) ||
                        attention?(temp_max, HEAT_ATTENTION_C) ||
                        attention?(wind_kmh, WIND_ATTENTION_KMH)

    "verde"
  end

  def self.attention?(value, limit)
    value.present? && value >= limit
  end
end
