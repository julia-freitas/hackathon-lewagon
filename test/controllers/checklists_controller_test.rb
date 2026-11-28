require "test_helper"

class ChecklistsControllerTest < ActionDispatch::IntegrationTest
  setup { sign_in users(:beatriz) }

  test "renders persisted progress for the latest neighborhood alert" do
    get checklist_path

    assert_response :success
    assert_select "[data-checklist-target='progressText']", text: "50% preparada"
    assert_select "input[type='checkbox'][checked]", count: 1
  end

  test "a newer alert starts with every item unchecked without deleting history" do
    Alert.create!(neighborhood: neighborhoods(:rocinha), kind: "vento", level: "amarelo", starts_on: Date.current + 1.day)

    get checklist_path

    assert_response :success
    assert_select "[data-checklist-target='progressText']", text: "0% preparada"
    assert Check.find_by!(user: users(:beatriz), alert: alerts(:current_rain)).checked?
  end

  test "uses the most recently published alert instead of the furthest scheduled alert" do
    alerts(:current_rain).update_column(:created_at, 3.hours.ago)
    Alert.create!(
      neighborhood: neighborhoods(:rocinha), kind: "calor", level: "laranja",
      starts_on: Date.current + 10.days, created_at: 2.hours.ago
    )
    recent_alert = Alert.create!(
      neighborhood: neighborhoods(:rocinha), kind: "vento", level: "amarelo",
      starts_on: Date.current, created_at: 1.hour.ago
    )
    Check.create!(
      user: users(:beatriz), checklist_item: checklist_items(:documents),
      alert: recent_alert, checked: true
    )

    get checklist_path

    assert_response :success
    assert_select ".scope2-alert-context", text: /vento/
    assert_select "[data-checklist-target='progressText']", text: "50% preparada"
  end

  test "handles an empty checklist without dividing by zero" do
    Check.delete_all
    ChecklistItem.delete_all

    get checklist_path

    assert_response :success
    assert_select "[data-checklist-target='progressText']", text: "0% preparada"
    assert_select ".scope2-empty", text: /Nenhum item cadastrado/
  end

  test "renders a safe empty state when there is no neighborhood alert" do
    Check.where(user: users(:beatriz)).delete_all
    neighborhoods(:rocinha).alerts.destroy_all

    get checklist_path

    assert_response :success
    assert_select ".scope2-empty", text: /Nenhum alerta disponível/
    assert_select "form.scope2-check-item", count: 0
  end
end
