# Pessoa 4 - post do mural (cenários 4.1 a 4.5)
class Post < ApplicationRecord
  REPORT_LIMIT = 3
  MAX_PHOTO_SIZE = 10.megabytes
  PHOTO_TYPES = %w[image/jpeg image/png image/webp image/heic image/heif].freeze

  belongs_to :user
  belongs_to :neighborhood
  has_many :reports, dependent: :destroy
  has_one_attached :photo

  scope :visible, -> { where(hidden: false) }
  scope :hidden_by_reports, -> { where(hidden: true) }
  scope :recent_first, -> { order(created_at: :desc) }

  validates :content, presence: true, length: { maximum: 1000 }
  validates :street, length: { maximum: 120 }
  validate :photo_is_valid

  def editable_by?(someone)
    someone == user
  end

  def deletable_by?(someone)
    someone == user || someone&.admin?
  end

  def reported_by?(someone)
    reports.exists?(user: someone)
  end

  # Chamado depois de cada denúncia nova (cenário 4.3)
  def hide_if_too_many_reports!
    update!(hidden: true) if reload.reports_count >= REPORT_LIMIT
  end

  # Painel de moderação: volta para o mural e zera as denúncias (cenário 4.5)
  def restore!
    transaction do
      reports.destroy_all
      update!(hidden: false, reports_count: 0)
    end
  end

  private

  def photo_is_valid
    return unless photo.attached?

    unless PHOTO_TYPES.include?(photo.blob.content_type)
      errors.add(:photo, "precisa ser uma imagem (JPG, PNG, WEBP ou HEIC)")
    end
    if photo.blob.byte_size > MAX_PHOTO_SIZE
      errors.add(:photo, "pode ter no máximo 10 MB")
    end
  end
end
