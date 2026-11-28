class CreateAlerts < ActiveRecord::Migration[7.2]
  def change
    create_table :alerts do |t|
      t.references :neighborhood, null: false, foreign_key: true
      t.string :kind
      t.string :level
      t.date :starts_on

      t.timestamps
    end
  end
end
