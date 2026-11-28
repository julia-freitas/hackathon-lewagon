# Pessoa 2 - tela Início em cards (visual do mockup /mockup, com dados reais)
class HomeController < ApplicationController
  def index
    @neighborhood = current_user.neighborhood || Neighborhood.order(:name).first
    return if @neighborhood.nil?

    @forecasts = @neighborhood.forecasts.where(date: Date.current..).order(:date).limit(7)
    @today = @forecasts.first
    @alert = @neighborhood.alerts.where(starts_on: [ Date.current, Date.current + 1 ]).order(:starts_on, created_at: :desc).first
    @posts = Post.visible.where(neighborhood: @neighborhood).recent_first.limit(2)
    @posts_count = Post.visible.where(neighborhood: @neighborhood).count
    @open_requests_count = HelpRequest.unresolved.count
    @shelters = Shelter.nearest_to(@neighborhood)
  end
end
