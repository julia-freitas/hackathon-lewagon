class AddTaquaraNeighborhood < ActiveRecord::Migration[7.2]
  class Neighborhood < ActiveRecord::Base
  end

  def up
    Neighborhood.find_or_create_by!(name: "Taquara") do |neighborhood|
      neighborhood.latitude = -22.92189
      neighborhood.longitude = -43.38465
    end
  end

  def down
    raise ActiveRecord::IrreversibleMigration, "Taquara pode ter usuários e previsões vinculados"
  end
end
