# Pessoa 5 - posso ajudar (cenários 5.2, 5.3)
class HelpOffersController < ApplicationController
  def create
    help_request = HelpRequest.find(params[:help_request_id])
    offer = help_request.help_offers.find_or_initialize_by(user: current_user)

    if offer.persisted? || offer.save
      # A tela do pedido decide o que mostrar: telefone (5.2) ou só a região (5.3)
      redirect_to help_request_path(help_request), notice: "Obrigado por se oferecer para ajudar!"
    else
      redirect_to help_request_path(help_request), alert: offer.errors.full_messages.to_sentence
    end
  end
end
