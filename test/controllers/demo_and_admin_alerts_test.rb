require "test_helper"

class DemoAndAdminAlertsTest < ActionDispatch::IntegrationTest
  test "pessoa comum não simula tempestade" do
    sign_in users(:beatriz)

    assert_no_difference("Alert.count") { post demo_storm_path }
    assert_redirected_to root_path
  end

  test "administrador simula tempestade no próprio bairro" do
    sign_in users(:admin_user)

    assert_difference("Alert.count", 1) { post demo_storm_path }
    assert_redirected_to root_path
    assert_equal "vermelho", neighborhoods(:rocinha).forecasts.find_by!(date: Date.current).level
  end

  test "histórico de alertas é só para administrador" do
    sign_in users(:beatriz)
    get admin_alerts_path
    assert_redirected_to root_path
  end

  test "administrador vê o histórico de alertas" do
    sign_in users(:admin_user)
    get admin_alerts_path

    assert_response :success
    assert_select ".tm-dia", Alert.count
  end
end
