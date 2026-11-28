# Pessoa 1: um dia de um bairro com o temporal do modo demo (cenário 1.5)
class DemoRun < ApplicationRecord
  belongs_to :neighborhood
  belongs_to :alert, optional: true

  def self.active?(neighborhood, date)
    exists?(neighborhood: neighborhood, date: date)
  end
end
