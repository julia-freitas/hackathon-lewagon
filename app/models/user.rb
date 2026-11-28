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
  validates :neighborhood, presence: true, if: -> { neighborhood_id.present? }
  validates :risk_area, inclusion: { in: RISK_AREAS }, allow_blank: true
end
