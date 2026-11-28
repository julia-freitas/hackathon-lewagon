# Pessoa 5 - "posso ajudar" (cenários 5.2, 5.3)
class HelpOffer < ApplicationRecord
  belongs_to :user
  belongs_to :help_request, counter_cache: true

  validates :user_id, uniqueness: { scope: :help_request_id }
  validate :not_own_request
  validate :request_is_open

  private

  def not_own_request
    errors.add(:base, "Você não pode ajudar o seu próprio pedido.") if help_request&.user_id == user_id
  end

  def request_is_open
    errors.add(:base, "Este pedido já foi encerrado.") if help_request && !help_request.open?
  end
end
