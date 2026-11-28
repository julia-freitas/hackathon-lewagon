class Alert < ApplicationRecord
  KINDS = %w[chuva vento calor].freeze

  belongs_to :neighborhood

  validates :kind, inclusion: { in: KINDS }
  validates :level, inclusion: { in: Forecast::LEVELS }
  validates :starts_on, presence: true
end
