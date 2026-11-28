class CreateHelpRequests < ActiveRecord::Migration[7.2]
  def change
    create_table :help_requests do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }
      t.string :kind, null: false
      t.text :description, null: false
      t.float :latitude, null: false
      t.float :longitude, null: false
      t.boolean :share_phone, default: false, null: false
      t.string :status, default: "open", null: false
      t.integer :help_offers_count, default: 0, null: false

      t.timestamps
    end
    add_index :help_requests, :status
  end
end
