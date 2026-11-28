# Pessoa 1 (cenário 1.1)
# Busca a previsão de 7 dias na Open-Meteo pelo centro do bairro.
# Devolve uma lista de hashes, um por dia. Se a API falhar, levanta OpenMeteoClient::Error.
require "net/http"

class OpenMeteoClient
  class Error < StandardError; end

  DEFAULT_URL = "https://api.open-meteo.com/v1/forecast".freeze
  DAILY = %w[precipitation_sum precipitation_probability_max temperature_2m_min
             temperature_2m_max wind_speed_10m_max].freeze

  def self.call(neighborhood)
    uri = URI(ENV.fetch("OPEN_METEO_URL", DEFAULT_URL))
    uri.query = URI.encode_www_form(
      latitude: neighborhood.latitude,
      longitude: neighborhood.longitude,
      daily: DAILY.join(","),
      timezone: "America/Sao_Paulo",
      forecast_days: 7
    )

    response = Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https",
                                                   open_timeout: 15, read_timeout: 15) do |http|
      http.get(uri.request_uri)
    end
    raise Error, "Open-Meteo respondeu #{response.code}" unless response.is_a?(Net::HTTPSuccess)

    daily = JSON.parse(response.body).fetch("daily")
    daily.fetch("time").each_with_index.map do |date, i|
      {
        date: Date.parse(date),
        rain_mm: daily["precipitation_sum"][i],
        rain_probability: daily["precipitation_probability_max"][i],
        temp_min: daily["temperature_2m_min"][i],
        temp_max: daily["temperature_2m_max"][i],
        wind_kmh: daily["wind_speed_10m_max"][i]
      }
    end
  rescue Error
    raise
  rescue StandardError => e
    # sem internet, timeout, endereço errado, resposta estranha...
    raise Error, "#{e.class}: #{e.message}"
  end
end
