# Pessoa 4 - denúncia de um post (cenário 4.3)
class Report < ApplicationRecord
  belongs_to :user
  belongs_to :post, counter_cache: true

  validates :user_id, uniqueness: { scope: :post_id, message: "já denunciou este post" }
  validate :cannot_report_own_post

  after_create_commit { post.hide_if_too_many_reports! }

  private

  def cannot_report_own_post
    errors.add(:base, "Você não pode denunciar o próprio post") if post && post.user_id == user_id
  end
end
