require "test_helper"

class ChecksControllerTest < ActionDispatch::IntegrationTest
  setup { sign_in users(:beatriz) }

  test "persists a change for the current user and returns progress" do
    item = checklist_items(:documents)

    assert_difference("Check.count", 1) do
      patch toggle_checklist_item_path(item), params: { check: { checked: "1" } }, as: :json
    end

    assert_response :success
    body = response.parsed_body
    assert_equal true, body["checked"]
    assert_equal 100, body["percentage"]
    assert Check.find_by!(user: users(:beatriz), checklist_item: item, alert: alerts(:current_rain)).checked?
  end

  test "persists an explicit uncheck" do
    check = checks(:prepared_flashlight)

    assert_no_difference("Check.count") do
      patch toggle_checklist_item_path(check.checklist_item),
        params: { check: { checked: "0" } }, as: :json
    end

    assert_response :success
    assert_equal false, response.parsed_body["checked"]
    assert_equal 0, response.parsed_body["percentage"]
    assert_not check.reload.checked?
  end

  test "does not modify another user's check" do
    other_check = Check.create!(
      user: users(:other_user),
      checklist_item: checklist_items(:documents),
      alert: alerts(:other_alert),
      checked: false
    )

    patch toggle_checklist_item_path(checklist_items(:documents)),
      params: { check: { checked: "1" }, user_id: users(:other_user).id, alert_id: alerts(:other_alert).id },
      as: :json

    assert_response :success
    assert_not other_check.reload.checked?
  end

  test "rejects updates when the user's neighborhood has no alert" do
    current_user = users(:beatriz)
    Check.where(user: current_user).delete_all
    current_user.neighborhood.alerts.destroy_all

    assert_no_difference("Check.count") do
      patch toggle_checklist_item_path(checklist_items(:documents)),
        params: { check: { checked: "1" } }, as: :json
    end

    assert_response :unprocessable_entity
    assert_equal "Nenhum alerta disponível.", response.parsed_body["error"]
  end
end
