# Pessoa 1 - modo demo (cenário 1.5)
# Simula uma tempestade hoje no bairro: ajusta a previsão do dia, cria um alerta vermelho de chuva
# e chama AlertNotifier. Cada chamada cria um alerta novo, para a demonstração poder ser repetida.
class DemoStorm
  def self.call(neighborhood)
    forecast = neighborhood.forecasts.find_or_initialize_by(date: Date.current)
    forecast.assign_attributes(rain_probability: 95, rain_mm: 80, temp_min: 21, temp_max: 26,
                               wind_kmh: 70, level: "vermelho", fetched_at: Time.current)
    forecast.save!

    alert = Alert.create!(neighborhood: neighborhood, kind: "chuva", level: "vermelho", starts_on: Date.current)
    notify(alert)
    alert
  end

  def self.notify(alert)
    AlertNotifier.call(alert)
  rescue StandardError => e
    Rails.logger.error("[DemoStorm] AlertNotifier falhou: #{e.class} #{e.message}")
  end
  private_class_method :notify
end
