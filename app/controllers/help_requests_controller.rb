# Pessoa 5 - pedidos de ajuda (cenários 5.1 a 5.4, 5.6)
class HelpRequestsController < ApplicationController
  before_action :set_help_request, only: %i[show resolve]

  def index
    @help_requests = HelpRequest.unresolved.includes(:user).recent_first
    @map_points = @help_requests.map { |r| r.map_data(current_user) }
  end

  def show
    @offered = @help_request.offered_by?(current_user)
    @show_phone = @help_request.phone_visible_to?(current_user)
  end

  def new
    @help_request = HelpRequest.new
  end

  # 5.1 - cria o pedido com a localização atual (vinda do GPS pelo geolocation_controller)
  def create
    @help_request = HelpRequest.new(help_request_params.merge(user: current_user))
    if @help_request.save
      redirect_to help_requests_path(focus: @help_request.id),
                  notice: "Pedido enviado! Ele já aparece no mapa para quem está perto."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def resolve
    unless @help_request.owned_by?(current_user)
      return redirect_to(@help_request, alert: "Só quem pediu pode encerrar o pedido.")
    end

    @help_request.resolve!
    redirect_to help_requests_path, notice: "Pedido encerrado. Que bom que deu certo!"
  end

  private

  def set_help_request
    @help_request = HelpRequest.includes(:user).find(params[:id])
  end

  def help_request_params
    params.require(:help_request).permit(:kind, :description, :latitude, :longitude, :share_phone)
  end
end
