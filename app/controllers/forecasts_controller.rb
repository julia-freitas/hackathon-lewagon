# Pessoa 2 - relatório do dia (cenários 2.2, 2.3)
class ForecastsController < ApplicationController
  def show
    neighborhood = current_user.neighborhood
    raise ActiveRecord::RecordNotFound unless neighborhood

    @forecast = neighborhood.forecasts.find(params[:id])
  end
end
