require "test_helper"

class WeatherLevelTest < ActiveSupport::TestCase
  test "chuva de 30 mm ou mais é alerta" do
    assert WeatherLevel.rain_alert?(30)
    assert_not WeatherLevel.rain_alert?(29.9)
    assert_not WeatherLevel.rain_alert?(nil)
  end

  test "calor só é alerta acima de 35 graus" do
    assert WeatherLevel.heat_alert?(35.1)
    assert_not WeatherLevel.heat_alert?(35)
    assert_not WeatherLevel.heat_alert?(nil)
  end

  test "níveis verde, amarelo e vermelho" do
    assert_equal "verde", WeatherLevel.for(rain_mm: 2, temp_max: 28)
    assert_equal "amarelo", WeatherLevel.for(rain_mm: 15, temp_max: 28)
    assert_equal "amarelo", WeatherLevel.for(rain_mm: 0, temp_max: 32)
    assert_equal "vermelho", WeatherLevel.for(rain_mm: 40, temp_max: 28)
    assert_equal "vermelho", WeatherLevel.for(rain_mm: 0, temp_max: 36)
    assert_equal "verde", WeatherLevel.for(rain_mm: nil, temp_max: nil)
  end
end
