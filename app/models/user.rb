class User < ApplicationRecord
  RISK_AREAS = [ "morro", "rio", "rua que alaga", "nenhum" ].freeze

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  belongs_to :neighborhood, optional: true
  has_many :push_subscriptions, dependent: :destroy # Pessoa 6 (cenário 6.1)
  has_many :checks, dependent: :destroy # Pessoa 2 (cenário 3.5: apagar conta apaga o checklist)

  validates :username, presence: true, uniqueness: { case_sensitive: false }
  validates :cep, format: { with: /\A[0-9]{5}-?[0-9]{3}\z/ }, allow_blank: true, if: :will_save_change_to_cep?
  validates :address_neighborhood, length: { maximum: 100 }, allow_blank: true
  validates :address_neighborhood, presence: true,
            if: -> { (new_record? && neighborhood.nil?) || will_save_change_to_address_neighborhood? }
  validates :risk_area, inclusion: { in: RISK_AREAS }, allow_blank: true

  before_validation :set_forecast_neighborhood, if: :will_save_change_to_address_neighborhood?

  def address_neighborhood_name
    address_neighborhood.nil? ? neighborhood&.name : address_neighborhood.presence
  end

  private

  def set_forecast_neighborhood
    self.address_neighborhood = address_neighborhood.to_s.strip
    name = I18n.transliterate(address_neighborhood).downcase
    self.neighborhood = if name.present?
      Neighborhood.all.find { |area| I18n.transliterate(area.name).downcase == name }
    end
    self.address_neighborhood = neighborhood.name if neighborhood
  end
end
