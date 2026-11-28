require "test_helper"

class ForecastsControllerTest < ActionDispatch::IntegrationTest
  setup { sign_in users(:beatriz) }

  test "renders all report metrics" do
    get forecast_path(forecasts(:today))

    assert_response :success
    assert_select ".scope2-metrics", text: /80%/
    assert_select ".scope2-metrics", text: /35\.0 mm/
    assert_select ".scope2-guidance", text: /Chuva forte/
  end

  test "shows extreme-heat guidance only above threshold" do
    get forecast_path(forecasts(:hot_day))

    assert_response :success
    assert_select "#heat-title", text: /calor extremo/i
    assert_select ".scope2-heat", text: /SAMU 192/
  end

  test "does not expose a forecast from another neighborhood" do
    get forecast_path(forecasts(:other_neighborhood))

    assert_response :not_found
  end

  test "does not show heat guidance at exactly 35 degrees" do
    forecasts(:hot_day).update!(temp_max: 35)

    get forecast_path(forecasts(:hot_day))

    assert_response :success
    assert_select "#heat-title", count: 0
  end
end
