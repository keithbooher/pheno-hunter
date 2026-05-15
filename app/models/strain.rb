class Strain < ApplicationRecord
  has_many :plants, dependent: :nullify
  has_many :crosses_as_mother, class_name: 'Cross', foreign_key: :mother_strain_id, dependent: :nullify
  has_many :crosses_as_father, class_name: 'Cross', foreign_key: :father_strain_id, dependent: :nullify

  validates :name, presence: true
end
