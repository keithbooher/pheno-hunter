class PhenoScoreValue < ApplicationRecord
  belongs_to :pheno_score
  belongs_to :rubric_trait, optional: true
end
