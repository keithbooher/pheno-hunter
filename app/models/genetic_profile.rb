class GeneticProfile < ApplicationRecord
  belongs_to :plant
  has_many :trait_expressions, dependent: :destroy
end
