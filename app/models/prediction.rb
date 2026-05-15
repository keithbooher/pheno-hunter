class Prediction < ApplicationRecord
  belongs_to :cross, optional: true

  def plant_a
    Plant.find_by(id: plant_a_id)
  end

  def plant_b
    Plant.find_by(id: plant_b_id)
  end
end
