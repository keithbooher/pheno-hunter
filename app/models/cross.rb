class Cross < ApplicationRecord
  belongs_to :mother_strain, class_name: 'Strain', optional: true
  belongs_to :father_strain, class_name: 'Strain', optional: true
  has_many :seed_batches, dependent: :destroy
  has_many :predictions, foreign_key: :cross_id, dependent: :nullify

  validates :name, presence: true
end
