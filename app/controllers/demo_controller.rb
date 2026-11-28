# Pessoa 1 - modo demo (cenário 1.5): só para administradores
class DemoController < ApplicationController
  before_action :require_admin!

  def storm
    neighborhood = current_user.neighborhood
    return redirect_to(profile_path, alert: "Escolha seu bairro no perfil para simular a tempestade.") unless neighborhood

    DemoStorm.call(neighborhood)
    redirect_to root_path, notice: "Tempestade simulada em #{neighborhood.name}. O alerta já aparece no Início.",
                           status: :see_other
  end
end
