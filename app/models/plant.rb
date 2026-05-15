class Plant < ApplicationRecord
  belongs_to :strain, optional: true
  belongs_to :seed_batch, optional: true
  belongs_to :mother, class_name: 'Plant', optional: true
  belongs_to :father, class_name: 'Plant', optional: true

  has_one :genetic_profile, dependent: :destroy
  has_many :grow_plants, dependent: :destroy
  has_many :grows, through: :grow_plants
  has_many :training_events, dependent: :nullify
  has_many :pheno_hunt_plants, dependent: :destroy
  has_many :pheno_hunts, through: :pheno_hunt_plants

  validates :name, presence: true
end
