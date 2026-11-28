# Pessoa 1 (cenários 1.2, 1.3)
# Olha as previsões de hoje em diante e cria alertas:
#   chuva >= 30 mm  -> alerta "chuva"
#   máxima > 35 °C  -> alerta "calor"
#   vento >= 60 km/h -> alerta "vento"
# Sem duplicar: se já existe alerta para bairro + dia + tipo, não cria outro
# e não chama AlertNotifier de novo (ninguém recebe o mesmo push duas vezes).
# Alertas de chuva/calor que a previsão nova não confirma mais são apagados
# (ex.: os alertas de exemplo dos seeds). Alertas do modo demo ficam.
class AlertCreator
  def self.call(log: method(:puts))
    created = 0
    removed = 0
    demo_alert_ids = DemoRun.where.not(alert_id: nil).pluck(:alert_id)

    Forecast.includes(:neighborhood).where(date: Date.current..).find_each do |forecast|
      wanted = { "chuva" => WeatherLevel.rain_alert?(forecast.rain_mm),
                 "calor" => WeatherLevel.heat_alert?(forecast.temp_max),
                 "vento" => WeatherLevel.wind_alert?(forecast.wind_kmh) }

      wanted.each do |kind, needed|
        scope = Alert.where(neighborhood: forecast.neighborhood, kind: kind, starts_on: forecast.date)

        unless needed
          removed += scope.where.not(id: demo_alert_ids).destroy_all.size
          next
        end
        next if scope.exists?

        alert = scope.create!(level: "vermelho")
        created += 1
        log.call "Alerta novo: #{kind} em #{forecast.neighborhood.name} (#{I18n.l(forecast.date)})"
        notify(alert)
      end
    end

    log.call "Alertas: #{created} novos, #{removed} antigos removidos"
    created
  end

  def self.notify(alert)
    AlertNotifier.call(alert)
  rescue StandardError => e
    # se o push falhar, o alerta continua salvo
    Rails.logger.error("[AlertCreator] AlertNotifier falhou: #{e.class} #{e.message}")
  end
end
