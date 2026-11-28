# Pessoa 1: tabelas próprias do escopo 1
#   demo_runs     = dias com o temporal do modo demo (o forecasts:update não sobrescreve esses dias)
#   forecast_runs = protocolo de cada atualização (deu certo ou não, e a mensagem)
class CreateDemoRunsAndForecastRuns < ActiveRecord::Migration[7.2]
  def change
    create_table :demo_runs do |t|
      # cascade: o db:seed apaga os bairros, e as linhas da demo vão junto
      t.references :neighborhood, null: false, foreign_key: { on_delete: :cascade }
      t.date :date, null: false
      t.references :alert, foreign_key: { on_delete: :nullify }
      t.timestamps
    end
    add_index :demo_runs, %i[neighborhood_id date], unique: true

    create_table :forecast_runs do |t|
      t.boolean :success, null: false, default: false
      t.text :message
      t.timestamps
    end
  end
end
