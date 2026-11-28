# Pessoa 1 - histórico de alertas (cenário 1.6) e ferramentas da demo
module Admin
  class AlertsController < ApplicationController
    include AdminOnly

    def index
      @counts = Alert.joins(:neighborhood).group("neighborhoods.name", :kind).count
                     .sort_by { |(bairro, kind), _| [ bairro, kind ] }
      @recent = Alert.includes(:neighborhood).order(created_at: :desc).limit(10)
      @last_fetch = Forecast.maximum(:fetched_at)
    end

    def refresh
      result = ForecastUpdater.call
      created = AlertCreator.call
      message = "Previsão atualizada em #{result[:updated]} bairros. Alertas novos: #{created}."
      message += " Falhou em: #{result[:failed].join(', ')} (ficou a última previsão salva)." if result[:failed].any?
      redirect_to admin_alerts_path, notice: message
    end
  end
end
