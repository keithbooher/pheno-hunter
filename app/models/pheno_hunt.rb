class PhenoHunt < ApplicationRecord
  belongs_to :grow
  has_many :pheno_hunt_plants, dependent: :destroy
  has_many :plants, through: :pheno_hunt_plants

  validates :name, presence: true
end
