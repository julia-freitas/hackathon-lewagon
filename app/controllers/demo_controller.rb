# Pessoa 1 - modo demo (cenário 1.5): grava uma tempestade para amanhã e dispara o alerta
class DemoController < ApplicationController
  include AdminOnly

  def storm
    neighborhood = current_user.neighborhood || Neighborhood.order(:name).first
    forecast = neighborhood.forecasts.find_or_initialize_by(date: Date.current + 1)
    forecast.update!(rain_mm: 85, rain_probability: 95, temp_min: 20, temp_max: 25, wind_kmh: 75,
                     level: "vermelho", fetched_at: Time.current)

    alert = neighborhood.alerts.find_or_initialize_by(kind: "chuva", starts_on: forecast.date)
    alert.update!(level: "vermelho")
    AlertNotifier.call(alert)

    redirect_to root_path, notice: "Modo demo: tempestade simulada para amanhã em #{neighborhood.name}. O alerta foi enviado."
  end
end
