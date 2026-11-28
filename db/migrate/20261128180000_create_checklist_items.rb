class CreateChecklistItems < ActiveRecord::Migration[7.2]
  def change
    create_table :checklist_items do |t|
      t.string :name, null: false
      t.integer :position, null: false

      t.timestamps
    end

    add_index :checklist_items, :name, unique: true
    add_index :checklist_items, :position
    add_check_constraint :checklist_items, "position >= 0", name: "checklist_items_position_non_negative"
  end
end
