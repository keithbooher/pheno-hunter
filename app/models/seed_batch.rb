class SeedBatch < ApplicationRecord
  belongs_to :cross, optional: true
  has_many :plants, dependent: :nullify
end
