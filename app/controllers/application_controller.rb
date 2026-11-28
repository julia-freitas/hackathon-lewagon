class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?

  PROFILE_FIELDS = %i[username phone cep street neighborhood_id risk_area vulnerable_people place_to_go].freeze

  protected

  # Pessoa 3: campos extras do cadastro e da edição da conta (cenários 3.1 a 3.4)
  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: PROFILE_FIELDS)
    devise_parameter_sanitizer.permit(:account_update, keys: PROFILE_FIELDS)
  end

  def require_admin!
    redirect_to root_path, alert: "Área só para administradores." unless current_user&.admin?
  end
end
