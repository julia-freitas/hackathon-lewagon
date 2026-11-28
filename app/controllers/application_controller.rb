class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  # Pessoa 3 - campos do cadastro e da tela Minha conta (cenários 3.1 e 3.4)
  def configure_permitted_parameters
    fields = %i[username phone cep street neighborhood_id risk_area vulnerable_people place_to_go]
    devise_parameter_sanitizer.permit(:sign_up, keys: fields)
    devise_parameter_sanitizer.permit(:account_update, keys: fields)
  end
end
