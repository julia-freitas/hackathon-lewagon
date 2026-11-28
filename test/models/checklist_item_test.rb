require "test_helper"

class ChecklistItemTest < ActiveSupport::TestCase
  test "requires a unique name and non-negative position" do
    duplicate = ChecklistItem.new(name: checklist_items(:flashlight).name, position: -1)

    assert_not duplicate.valid?
    assert duplicate.errors[:name].present?
    assert duplicate.errors[:position].present?
  end

  test "orders items by position" do
    assert_equal [ 0, 1 ], ChecklistItem.ordered.pluck(:position)
  end
end
