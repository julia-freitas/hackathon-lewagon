class CreateHelpOffers < ActiveRecord::Migration[7.2]
  def change
    create_table :help_offers do |t|
      t.references :user, null: false, foreign_key: { on_delete: :cascade }
      t.references :help_request, null: false, foreign_key: { on_delete: :cascade }

      t.timestamps
    end
    add_index :help_offers, %i[user_id help_request_id], unique: true
  end
end
