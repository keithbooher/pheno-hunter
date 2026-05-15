class PhenoHuntPlant < ApplicationRecord
  belongs_to :pheno_hunt
  belongs_to :plant
  has_many :pheno_scores, dependent: :destroy
end
