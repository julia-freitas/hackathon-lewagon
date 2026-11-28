# Pessoa 1 (cenários 1.2, 1.3)
# Olha as previsões de hoje em diante e cria alertas:
#   chuva >= 30 mm  -> alerta "chuva"
#   máxima > 35 °C  -> alerta "calor"
# Sem duplicar: se já existe alerta para bairro + dia + tipo, não cria outro
# e não chama AlertNotifier de novo (ninguém recebe o mesmo push duas vezes).
class AlertCreator
  def self.call(log: method(:puts))
    created = 0

    Forecast.includes(:neighborhood).where(date: Date.current..).find_each do |forecast|
      kinds = []
      kinds << "chuva" if WeatherLevel.rain_alert?(forecast.rain_mm)
      kinds << "calor" if WeatherLevel.heat_alert?(forecast.temp_max)

      kinds.each do |kind|
        alert = Alert.find_or_initialize_by(neighborhood: forecast.neighborhood, kind: kind,
                                            starts_on: forecast.date)
        next if alert.persisted?

        alert.level = "vermelho"
        alert.save!
        created += 1
        log.call "Alerta novo: #{kind} em #{forecast.neighborhood.name} (#{I18n.l(forecast.date)})"
        notify(alert)
      end
    end

    log.call "Alertas: #{created} novos"
    created
  end

  def self.notify(alert)
    AlertNotifier.call(alert)
  rescue StandardError => e
    # se o push falhar, o alerta continua salvo
    Rails.logger.error("[AlertCreator] AlertNotifier falhou: #{e.class} #{e.message}")
  end
end
