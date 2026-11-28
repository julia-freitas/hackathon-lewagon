class ChecklistItem < ApplicationRecord
  has_many :checks, dependent: :restrict_with_error

  scope :ordered, -> { order(:position, :id) }

  validates :name, presence: true, uniqueness: true
  validates :position, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
end
