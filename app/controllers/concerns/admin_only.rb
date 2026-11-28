# Só moderadores (usuários com admin: true)
module AdminOnly
  extend ActiveSupport::Concern

  included do
    before_action :require_admin!
  end

  private

  def require_admin!
    redirect_to root_path, alert: "Área só para moderadores." unless current_user&.admin?
  end
end
