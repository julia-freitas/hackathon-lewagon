# Pessoa 5 - pedido de ajuda (cenários 5.1 a 5.3)
class HelpRequest < ApplicationRecord
  RADIUS_METERS = 300
  # Desloca o centro do círculo até ~120 m para não revelar o endereço exato
  BLUR_METERS = 120

  KINDS = {
    "resgate" => { label: "Resgate", icon: :sos, color: "#d7263d" },
    "abrigo" => { label: "Abrigo", icon: :shelter, color: "#e67e22" },
    "agua_comida" => { label: "Água e comida", icon: :water, color: "#2b7cff" },
    "saude" => { label: "Saúde / remédio", icon: :health, color: "#8e44ad" },
    "transporte" => { label: "Transporte", icon: :car, color: "#16a085" },
    "outro" => { label: "Outro", icon: :people, color: "#5d6b78" }
  }.freeze

  # Escopo do projeto: Estado do Rio de Janeiro (retângulo aproximado do estado).
  # Ideal no futuro: validar com o polígono oficial do IBGE.
  RJ_BOUNDS = { south: -23.37, west: -44.89, north: -20.76, east: -40.96 }.freeze
  RJ_CENTER = { latitude: -22.9068, longitude: -43.1729 }.freeze

  belongs_to :user
  has_many :help_offers, dependent: :destroy

  scope :unresolved, -> { where(status: "open") }
  scope :recent_first, -> { order(created_at: :desc) }

  validates :kind, inclusion: { in: KINDS.keys, message: "não foi escolhido" }
  validates :description, presence: true, length: { minimum: 5, maximum: 280 }
  validates :latitude, presence: { message: "não encontrada: permita o acesso à localização" }
  validates :longitude, presence: { message: "não encontrada: permita o acesso à localização" }
  validates :status, inclusion: { in: %w[open resolved] }
  validate :inside_rio_de_janeiro

  before_create :blur_location

  def self.inside_rj?(lat, lng)
    lat.to_f.between?(RJ_BOUNDS[:south], RJ_BOUNDS[:north]) &&
      lng.to_f.between?(RJ_BOUNDS[:west], RJ_BOUNDS[:east])
  end

  def kind_info
    KINDS.fetch(kind, KINDS["outro"])
  end

  def open?
    status == "open"
  end

  def owned_by?(someone)
    someone == user
  end

  def offered_by?(someone)
    help_offers.exists?(user: someone)
  end

  # O telefone só aparece para quem clicou "Posso ajudar" e se quem pediu autorizou (5.2 / 5.3)
  def phone_visible_to?(someone)
    share_phone? && user.phone.present? && offered_by?(someone)
  end

  # Dados que vão para o mapa: nunca incluem telefone nem nome completo
  def map_data(viewer)
    {
      id: id,
      lat: latitude,
      lng: longitude,
      radius: RADIUS_METERS,
      kind: kind_info[:label],
      icon: kind_info[:icon],
      color: kind_info[:color],
      mine: owned_by?(viewer),
      url: Rails.application.routes.url_helpers.help_request_path(self)
    }
  end

  def resolve!
    update!(status: "resolved")
  end

  private

  def inside_rio_de_janeiro
    return if latitude.blank? || longitude.blank?
    return if self.class.inside_rj?(latitude, longitude)

    errors.add(:base, "A Rede de Ajuda atende apenas o Estado do Rio de Janeiro.")
  end

  def blur_location
    distance = rand * BLUR_METERS
    angle = rand * 2 * Math::PI
    self.latitude += (distance * Math.cos(angle)) / 111_320
    self.longitude += (distance * Math.sin(angle)) / (111_320 * Math.cos(latitude * Math::PI / 180))
  end
end
