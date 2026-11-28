# Pessoa 1 - modo demo (cenário 1.5)
# Ativar: temporal amanhã na Rocinha (80 mm, 95 %), nível vermelho, alerta novo e push.
# Resetar: apaga o alerta da demo e busca a previsão real de novo.
class DemoMode
  NEIGHBORHOOD = "Rocinha".freeze
  STORM = { rain_mm: 80.0, rain_probability: 95, wind_kmh: 50.0, level: "vermelho" }.freeze

  def self.active?
    DemoRun.exists?
  end

  def self.activate!
    neighborhood = Neighborhood.find_by!(name: NEIGHBORHOOD)
    date = Date.tomorrow

    forecast = neighborhood.forecasts.find_or_initialize_by(date: date)
    forecast.assign_attributes(STORM)
    forecast.temp_min ||= 21
    forecast.temp_max ||= 25
    forecast.fetched_at = Time.current
    forecast.save!

    # Se já existe um alerta de chuva para amanhã, ele sai para a demo criar um novo
    # (assim a plateia vê o alerta chegando e o push é enviado).
    Alert.where(neighborhood: neighborhood, kind: "chuva", starts_on: date).destroy_all
    alert = Alert.create!(neighborhood: neighborhood, kind: "chuva", level: "vermelho", starts_on: date)

    run = DemoRun.find_or_initialize_by(neighborhood: neighborhood, date: date)
    run.update!(alert: alert)
    AlertCreator.notify(alert)
    alert
  end

  def self.reset!(log: ->(_msg) { })
    DemoRun.includes(:alert).find_each do |run|
      run.alert&.destroy
    end
    DemoRun.delete_all
    ForecastUpdater.call(log: log)
    AlertCreator.call(log: log)
  end
end
