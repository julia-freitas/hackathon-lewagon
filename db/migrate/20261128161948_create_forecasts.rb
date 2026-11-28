class CreateForecasts < ActiveRecord::Migration[7.2]
  def change
    create_table :forecasts do |t|
      t.references :neighborhood, null: false, foreign_key: true
      t.date :date
      t.integer :rain_probability
      t.float :rain_mm
      t.float :temp_min
      t.float :temp_max
      t.float :wind_kmh
      t.string :level, default: "verde"
      t.datetime :fetched_at

      t.timestamps
    end
    add_index :forecasts, [ :neighborhood_id, :date ], unique: true
  end
end
