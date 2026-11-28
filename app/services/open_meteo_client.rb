require "net/http"
require "json"

# Pessoa 1 (cenário 1.1) - previsão de 7 dias da Open-Meteo pelo ponto central do bairro.
# API gratuita, sem chave: https://open-meteo.com
class OpenMeteoClient
  class Error < StandardError; end

  URL = "https://api.open-meteo.com/v1/forecast".freeze
  DAILY = %w[
    precipitation_sum precipitation_probability_max temperature_2m_max
    temperature_2m_min wind_gusts_10m_max weather_code
  ].freeze

  # Devolve uma lista de dias: [{ date:, rain_mm:, rain_probability:, temp_max:, temp_min:, wind_kmh:, weather_code: }]
  def self.call(neighborhood)
    uri = URI(URL)
    uri.query = URI.encode_www_form(
      latitude: neighborhood.latitude, longitude: neighborhood.longitude,
      daily: DAILY.join(","), timezone: "America/Sao_Paulo", forecast_days: 7
    )
    response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, open_timeout: 5, read_timeout: 8) do |http|
      http.get(uri.request_uri)
    end
    data = JSON.parse(response.body)
    raise Error, data["reason"] || "HTTP #{response.code}" if !response.is_a?(Net::HTTPSuccess) || data["error"]

    parse(data)
  rescue Timeout::Error, SocketError, SystemCallError, OpenSSL::SSL::SSLError, JSON::ParserError, Net::HTTPError => e
    raise Error, e.message
  end

  def self.parse(data)
    daily = data.fetch("daily")
    daily.fetch("time").each_with_index.map do |day, i|
      {
        date: Date.parse(day),
        rain_mm: daily["precipitation_sum"][i].to_f,
        rain_probability: daily["precipitation_probability_max"][i].to_i,
        temp_max: daily["temperature_2m_max"][i].to_f,
        temp_min: daily["temperature_2m_min"][i].to_f,
        wind_kmh: daily["wind_gusts_10m_max"][i].to_f,
        weather_code: daily["weather_code"][i].to_i
      }
    end
  end
end
