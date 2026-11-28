require "test_helper"

class CheckTest < ActiveSupport::TestCase
  test "rejects duplicate user item and alert combinations" do
    duplicate = Check.new(
      user: users(:beatriz),
      checklist_item: checklist_items(:flashlight),
      alert: alerts(:current_rain),
      checked: false
    )

    assert_not duplicate.valid?
    assert duplicate.errors[:checklist_item_id].present?
  end

  test "rejects an alert from another neighborhood" do
    check = Check.new(
      user: users(:beatriz),
      checklist_item: checklist_items(:documents),
      alert: alerts(:other_alert),
      checked: true
    )

    assert_not check.valid?
    assert check.errors[:alert].present?
  end
end
