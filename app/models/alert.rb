class Alert < ApplicationRecord
  KINDS = %w[chuva vento calor].freeze

  belongs_to :neighborhood
  has_many :checks, dependent: :restrict_with_error

  validates :kind, inclusion: { in: KINDS }
  validates :level, inclusion: { in: Forecast::LEVELS }
  validates :starts_on, presence: true
end
