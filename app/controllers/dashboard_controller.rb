class DashboardController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :authenticate_user!

  def index
    render json: {
      counts: {
        strains: Strain.count,
        plants: Plant.count,
        grows: Grow.count,
        pheno_hunts: PhenoHunt.count,
        crosses: Cross.count,
        traits: Trait.count,
        keepers: Plant.where(is_keeper: true).count,
        seed_batches: SeedBatch.count
      },
      recent_grows: Grow.order(created_at: :desc).limit(5),
      recent_hunts: PhenoHunt.order(created_at: :desc).limit(5)
    }
  end
end
