class PlantsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create, :update, :destroy, :promote_to_keeper]
  before_action :authenticate_user!
  before_action :set_plant, only: [:show, :update, :destroy, :promote_to_keeper]

  def index
    @plants = Plant.includes(:strain).order(created_at: :desc)
    render json: @plants
  end

  def show
    render json: @plant.as_json.merge(genetic_profile: @plant.genetic_profile)
  end

  def create
    @plant = Plant.new(plant_params)
    if @plant.save
      render json: @plant, status: :created
    else
      render json: { errors: @plant.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @plant.update(plant_params)
      render json: @plant
    else
      render json: { errors: @plant.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @plant.destroy
    head :no_content
  end

  def promote_to_keeper
    keeper_name = params[:keeper_name].presence || "#{@plant.strain&.name} ##{@plant.id}"
    @plant.update!(is_keeper: true, keeper_name: keeper_name)
    @plant.create_genetic_profile! unless @plant.genetic_profile
    render json: @plant
  end

  private

  def set_plant
    @plant = Plant.find(params[:id])
  end

  def plant_params
    params.require(:plant).permit(:name, :plant_code, :sex, :observed_sex, :status, :strain_id, :seed_batch_id,
                                   :mother_id, :father_id, :is_keeper, :keeper_name, :born_on, :harvested_on, :notes, :tags)
  end
end
