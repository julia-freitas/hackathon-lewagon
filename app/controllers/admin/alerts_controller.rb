# Pessoa 1 - histórico de alertas (cenário 1.6): só para administradores
class Admin::AlertsController < ApplicationController
  before_action :require_admin!

  def index
    @alerts = Alert.includes(:neighborhood).order(created_at: :desc, id: :desc).limit(200)
  end
end
