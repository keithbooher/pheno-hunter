class RubricTrait < ApplicationRecord
  belongs_to :rubric
  has_many :pheno_score_values, dependent: :destroy
end
