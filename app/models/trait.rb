class Trait < ApplicationRecord
  has_many :trait_expressions, dependent: :destroy

  validates :name, presence: true
end
