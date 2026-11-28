class AddProfileToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :username, :string
    add_column :users, :phone, :string
    add_column :users, :cep, :string
    add_column :users, :street, :string
    add_reference :users, :neighborhood, null: true, foreign_key: true
    add_column :users, :risk_area, :string
    add_column :users, :vulnerable_people, :boolean, default: false
    add_column :users, :place_to_go, :boolean, default: false
    add_column :users, :admin, :boolean, default: false, null: false
    add_index :users, "lower(username)", unique: true, name: "index_users_on_lower_username"
  end
end
