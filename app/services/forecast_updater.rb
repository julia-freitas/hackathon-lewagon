# Pessoa 1 (cenários 1.1, 1.4)
# Grava a previsão de cada bairro em forecasts (um registro por bairro e dia: atualiza, não duplica).
# Se a API falhar para um bairro, não mexe nas previsões dele: a última previsão fica,
# e fetched_at continua mostrando quando ela foi buscada ("atualizada às HH:MM").
# Dias com o modo demo ativo (DemoRun) não são sobrescritos.
class ForecastUpdater
  def self.call(log: method(:puts))
    ok = 0
    failures = []

    Neighborhood.order(:name).find_each do |neighborhood|
      log.call "Buscando #{neighborhood.name}..."
      days = OpenMeteoClient.call(neighborhood)
      now = Time.current
      saved = 0

      days.each do |day|
        next if DemoRun.active?(neighborhood, day[:date])

        forecast = neighborhood.forecasts.find_or_initialize_by(date: day[:date])
        forecast.assign_attributes(day.except(:date))
        forecast.level = WeatherLevel.for(rain_mm: day[:rain_mm], temp_max: day[:temp_max],
                                          wind_kmh: day[:wind_kmh])
        forecast.fetched_at = now
        forecast.save!
        saved += 1
      end
      ok += 1
      log.call "  #{saved} dias gravados#{' (dia da demo mantido)' if saved < days.size}"
    rescue OpenMeteoClient::Error => e
      failures << neighborhood.name
      log.call "  FALHOU: #{e.message} (previsão antiga mantida)"
      Rails.logger.error("[ForecastUpdater] #{neighborhood.name}: #{e.message}")
    end

    message = "#{ok} bairros atualizados"
    message += ", falha em: #{failures.join(', ')}" if failures.any?
    ForecastRun.create!(success: failures.empty?, message: message)
    log.call "Previsão: #{message}"
    { ok: ok, failures: failures }
  end
end
