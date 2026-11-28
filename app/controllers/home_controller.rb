# Pessoa 2 - tela Início
class HomeController < ApplicationController
  def index
    @neighborhood = current_user.neighborhood
    return unless @neighborhood

    @today_forecast = @neighborhood.forecasts.find_by(date: Date.current)
    @alert = @neighborhood.alerts
      .where(starts_on: [ Date.current, Date.current + 1.day ])
      .order(:starts_on, created_at: :desc)
      .first
  end
end
