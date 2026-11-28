# Pessoa 1 - painel do clima para administradores (/admin/alerts)
# Mostra a última atualização, a previsão de 7 dias por bairro, os alertas e os botões da demo.
class Admin::AlertsController < ApplicationController
  before_action :require_admin!

  def index
    @last_run = ForecastRun.last_run
    @runs = ForecastRun.order(created_at: :desc).limit(5)
    @last_fetch = Forecast.maximum(:fetched_at)
    @neighborhoods = Neighborhood.order(:name)
                                 .includes(:forecasts)
    @alerts = Alert.includes(:neighborhood).where(starts_on: Date.current..).order(:starts_on, :kind)
    @demo_alert_ids = DemoRun.pluck(:alert_id).compact
    @demo_active = DemoMode.active?
  end

  private

  def require_admin!
    redirect_to root_path, alert: "Área só para administradores." unless current_user.admin?
  end
end
