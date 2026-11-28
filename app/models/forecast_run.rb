# Pessoa 1: protocolo de cada forecasts:update (aparece no painel do clima)
class ForecastRun < ApplicationRecord
  def self.last_run
    order(created_at: :desc).first
  end
end
