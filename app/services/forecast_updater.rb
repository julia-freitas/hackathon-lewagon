# Pessoa 1 (cenários 1.1 e 1.4) - grava a previsão de cada bairro.
# Se a API falhar, não apaga nada: fica a última previsão salva, com o horário em fetched_at.
class ForecastUpdater
  def self.call
    result = { updated: 0, failed: [] }
    Neighborhood.find_each do |neighborhood|
      days = OpenMeteoClient.call(neighborhood)
      save(neighborhood, days)
      result[:updated] += 1
    rescue OpenMeteoClient::Error => e
      Rails.logger.warn("[ForecastUpdater] #{neighborhood.name}: #{e.message}")
      result[:failed] << neighborhood.name
    end
    result
  end

  def self.save(neighborhood, days)
    now = Time.current
    days.each do |day|
      forecast = neighborhood.forecasts.find_or_initialize_by(date: day[:date])
      forecast.update!(
        rain_mm: day[:rain_mm], rain_probability: day[:rain_probability],
        temp_max: day[:temp_max], temp_min: day[:temp_min], wind_kmh: day[:wind_kmh],
        level: ForecastLevel.call(**day.slice(:rain_mm, :wind_kmh, :temp_max, :weather_code)),
        fetched_at: now
      )
    end
  end
end
