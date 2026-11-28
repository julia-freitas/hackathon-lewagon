class CreateChecks < ActiveRecord::Migration[7.2]
  def change
    create_table :checks do |t|
      t.references :user, null: false, foreign_key: true
      t.references :checklist_item, null: false, foreign_key: true
      t.references :alert, null: false, foreign_key: true
      t.boolean :checked, null: false, default: false

      t.timestamps
    end

    add_index :checks, [ :user_id, :checklist_item_id, :alert_id ],
      unique: true, name: "index_checks_on_user_item_alert"
  end
end
