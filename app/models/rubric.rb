class Rubric < ApplicationRecord
  has_many :rubric_traits, dependent: :destroy
  has_many :pheno_scores, dependent: :nullify

  validates :name, presence: true
end
