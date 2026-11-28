class User < ApplicationRecord
  RISK_AREAS = [ "morro", "rio", "rua que alaga", "nenhum" ].freeze

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  belongs_to :neighborhood, optional: true
  has_many :checks, dependent: :restrict_with_error

  validates :username, presence: true, uniqueness: { case_sensitive: false }
  validates :risk_area, inclusion: { in: RISK_AREAS }, allow_blank: true
end
