class AddAddressNeighborhoodToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :address_neighborhood, :string
  end
end
