class CreateShelters < ActiveRecord::Migration[7.2]
  def change
    create_table :shelters do |t|
      t.string :name, null: false
      t.string :address, null: false
      t.decimal :latitude, precision: 10, scale: 6, null: false
      t.decimal :longitude, precision: 10, scale: 6, null: false
      t.string :phone

      t.timestamps
    end
  end
end
