require "test_helper"

class GuidanceHelperTest < ActionView::TestCase
  test "selects strong-rain guidance before other conditions" do
    forecast = Forecast.new(rain_mm: 30, wind_kmh: 80)

    assert_equal "Chuva forte: proteja-se", guidance_for(forecast)[:title]
  end

  test "selects wind guidance when rain is below threshold" do
    forecast = Forecast.new(rain_mm: 5, wind_kmh: 60)

    assert_equal "Ventania: fique em local seguro", guidance_for(forecast)[:title]
  end

  test "shows heat guidance only above 35 degrees" do
    assert extreme_heat?(Forecast.new(temp_max: 35.1))
    assert_not extreme_heat?(Forecast.new(temp_max: 35.0))
    assert_not extreme_heat?(Forecast.new(temp_max: nil))
  end

  test "heat guidance mentions SAMU and avoids unsafe roof advice" do
    text = heat_guidance.join(" ")

    assert_includes text, "SAMU 192"
    assert_not_includes text.downcase, "telhado"
  end
end
