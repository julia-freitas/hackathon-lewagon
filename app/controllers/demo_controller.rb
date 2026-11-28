# Pessoa 1 - botões do painel do clima (cenário 1.5)
# Usa a rota que já existe (POST /demo/storm) com o parâmetro "acao":
#   atualizar = busca a previsão real agora
#   ativar    = modo demo: temporal amanhã na Rocinha
#   resetar   = tira a demo e busca a previsão real
class DemoController < ApplicationController
  before_action :require_admin!

  def storm
    notice =
      case params[:acao]
      when "ativar"
        alert = DemoMode.activate!
        "Modo demo ativo: temporal amanhã em #{alert.neighborhood.name} e alerta enviado."
      when "resetar"
        DemoMode.reset!
        "Demo desligada. Previsão real buscada de novo."
      else
        ForecastUpdater.call(log: ->(_msg) { })
        novos = AlertCreator.call(log: ->(_msg) { })
        run = ForecastRun.last_run
        "Atualização: #{run.message}. #{novos} alerta(s) novo(s)."
      end
    redirect_to admin_alerts_path, notice: notice, status: :see_other
  end

  private

  def require_admin!
    redirect_to root_path, alert: "Área só para administradores." unless current_user.admin?
  end
end
