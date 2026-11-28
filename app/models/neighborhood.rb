class Neighborhood < ApplicationRecord
  has_many :forecasts, dependent: :destroy
  has_many :alerts, dependent: :destroy
  has_many :users, dependent: :nullify

  validates :name, presence: true, uniqueness: true
  validates :latitude, :longitude, presence: true
end
