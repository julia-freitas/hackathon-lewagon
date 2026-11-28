class CreatePosts < ActiveRecord::Migration[7.2]
  def change
    create_table :posts do |t|
      t.references :user, null: false, foreign_key: true
      t.references :neighborhood, null: false, foreign_key: true
      t.string :street
      t.text :content, null: false
      t.boolean :hidden, default: false, null: false
      t.integer :reports_count, default: 0, null: false

      t.timestamps
    end
  end
end
