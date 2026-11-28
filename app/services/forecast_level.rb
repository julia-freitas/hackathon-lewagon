# Pessoa 1 - nível de risco de um dia (fonte única dos limites)
# | Variável | Tranquilo | Atenção    | Cuidado    | Perigo    |
# | Chuva    | < 10 mm   | 10–34,9    | 35–79,9    | >= 80 mm  |
# | Rajada   | < 40 km/h | 40–59,9    | 60–89,9    | >= 90     |
# | Máxima   | < 35 °C   | 35–37,9    | 38–39,9    | >= 40 °C  |
# Trovoada (código WMO >= 95) é no mínimo "Cuidado".
class ForecastLevel
  LEVELS = %w[verde amarelo laranja vermelho].freeze

  def self.call(rain_mm:, wind_kmh:, temp_max:, weather_code: 0)
    levels = [
      step(rain_mm, 10, 35, 80),
      step(wind_kmh, 40, 60, 90),
      step(temp_max, 35, 38, 40)
    ]
    levels << 2 if weather_code.to_i >= 95
    LEVELS.fetch(levels.max)
  end

  def self.step(value, yellow, orange, red)
    value = value.to_f
    return 3 if value >= red
    return 2 if value >= orange
    return 1 if value >= yellow

    0
  end
end
