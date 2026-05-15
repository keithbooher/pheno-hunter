class Grow < ApplicationRecord
  has_many :grow_plants, dependent: :destroy
  has_many :plants, through: :grow_plants
  has_many :environment_logs, dependent: :destroy
  has_many :feed_events, dependent: :destroy
  has_many :training_events, dependent: :destroy
  has_many :pheno_hunts, dependent: :nullify

  validates :name, presence: true
end
