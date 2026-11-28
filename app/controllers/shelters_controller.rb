# Pessoa 6 - aba Mapa com abrigos (cenário 6.3)
class SheltersController < ApplicationController
  def index
    @neighborhood = current_user.neighborhood
    @shelters = Shelter.nearest_to(@neighborhood)
  end
end
