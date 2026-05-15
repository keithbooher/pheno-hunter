class PhenoScore < ApplicationRecord
  belongs_to :pheno_hunt_plant
  belongs_to :rubric, optional: true
  has_many :pheno_score_values, dependent: :destroy
end
