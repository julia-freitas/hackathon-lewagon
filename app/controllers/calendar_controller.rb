# Pessoa 2 - calendário (cenário 2.1)
class CalendarController < ApplicationController
  def index
    @dates = (Date.current..(Date.current + 6.days)).to_a
    @forecasts = if current_user.neighborhood
      current_user.neighborhood.forecasts.where(date: @dates).index_by(&:date)
    else
      {}
    end
  end
end
