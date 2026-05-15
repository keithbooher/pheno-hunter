class PlantsController < ApplicationController
  before_action :set_plant, only: [:show, :edit, :update, :destroy, :promote_to_keeper]

  def index
    @plants = Plant.includes(:strain).order(created_at: :desc)
  end

  def show
    @genetic_profile = @plant.genetic_profile
  end

  def new
    @plant = Plant.new
    @strains = Strain.order(:name)
  end

  def create
    @plant = Plant.new(plant_params)
    if @plant.save
      redirect_to @plant, notice: "Plant created."
    else
      @strains = Strain.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @strains = Strain.order(:name)
  end

  def update
    if @plant.update(plant_params)
      redirect_to @plant, notice: "Plant updated."
    else
      @strains = Strain.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @plant.destroy
    redirect_to plants_path, notice: "Plant deleted."
  end

  def promote_to_keeper
    @plant.update(is_keeper: true, keeper_name: params[:keeper_name].presence || "#{@plant.strain&.name} ##{@plant.id}")
    @plant.create_genetic_profile! unless @plant.genetic_profile
    redirect_to @plant, notice: "Promoted to keeper."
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
