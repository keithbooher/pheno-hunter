class FeedEvent < ApplicationRecord
  belongs_to :grow
  has_many :feed_products, dependent: :destroy
end
