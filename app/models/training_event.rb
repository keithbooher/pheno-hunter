class TrainingEvent < ApplicationRecord
  belongs_to :grow
  belongs_to :plant, optional: true
end
