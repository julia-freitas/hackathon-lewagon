# Pessoa 6 (cenário 6.3)
class Shelter < ApplicationRecord
  EARTH_RADIUS_KM = 6371.0

  validates :name, :address, presence: true
  validates :latitude, :longitude, presence: true

  # Os abrigos mais próximos de um bairro, do mais perto para o mais longe.
  def self.nearest_to(neighborhood, limit: 3)
    return [] if neighborhood&.latitude.nil? || neighborhood&.longitude.nil?

    all.sort_by { |shelter| shelter.distance_km_to(neighborhood.latitude, neighborhood.longitude) }.first(limit)
  end

  # Distância em linha reta (km) até um ponto, pela fórmula de haversine.
  def distance_km_to(other_latitude, other_longitude)
    return nil if latitude.nil? || longitude.nil? || other_latitude.nil? || other_longitude.nil?

    lat1, lon1, lat2, lon2 = [ latitude, longitude, other_latitude, other_longitude ].map { |v| v.to_f * Math::PI / 180 }

    delta_lat = lat2 - lat1
    delta_lon = lon2 - lon1

    a = Math.sin(delta_lat / 2)**2 + (Math.cos(lat1) * Math.cos(lat2) * Math.sin(delta_lon / 2)**2)
    c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a))

    EARTH_RADIUS_KM * c
  end

  # Link do Google Maps para abrir a rota até o abrigo ("como chegar").
  def directions_url
    "https://www.google.com/maps/dir/?api=1&destination=#{latitude},#{longitude}"
  end
end
