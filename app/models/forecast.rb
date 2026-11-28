class Forecast < ApplicationRecord
  LEVELS = %w[verde amarelo laranja vermelho].freeze

  belongs_to :neighborhood

  validates :date, presence: true, uniqueness: { scope: :neighborhood_id }
  validates :level, inclusion: { in: LEVELS }
end
