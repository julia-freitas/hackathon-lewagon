require "test_helper"

class CalendarControllerTest < ActionDispatch::IntegrationTest
  setup { sign_in users(:beatriz) }

  test "renders exactly seven days for the signed-in user's neighborhood" do
    get calendar_path

    assert_response :success
    assert_select ".scope2-day-card", count: 7
    assert_select "a[href='#{forecast_path(forecasts(:today))}']"
    assert_select "a[href='#{forecast_path(forecasts(:other_neighborhood))}']", count: 0
  end
end
