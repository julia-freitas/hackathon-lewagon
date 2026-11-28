require "test_helper"

class ForecastPresentationHelperTest < ActionView::TestCase
  test "maps known and unknown alert levels" do
    assert_equal "Alerta", level_label("laranja")
    assert_equal "Nível não informado", level_label("desconhecido")
  end

  test "uses deterministic weather precedence" do
    assert_equal "Chuva forte", weather_label(Forecast.new(rain_mm: 30, wind_kmh: 90, temp_max: 40))
    assert_equal "Ventania", weather_label(Forecast.new(rain_mm: 0, wind_kmh: 60, temp_max: 40))
    assert_equal "Calor extremo", weather_label(Forecast.new(rain_mm: 0, wind_kmh: 10, temp_max: 35.1))
    assert_equal "Chuva", weather_label(Forecast.new(rain_probability: 40, rain_mm: 0, wind_kmh: 10, temp_max: 30))
  end
end
