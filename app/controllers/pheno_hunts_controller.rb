class PhenoHuntsController < ApplicationController
  before_action :set_pheno_hunt, only: [:show, :edit, :update, :destroy, :board, :compare]

  def index
    @pheno_hunts = PhenoHunt.includes(:grow).order(created_at: :desc)
  end

  def show
    @hunt_plants = @pheno_hunt.pheno_hunt_plants.includes(:plant)
  end

  def new
    @pheno_hunt = PhenoHunt.new
    @grows = Grow.order(:name)
  end

  def create
    @pheno_hunt = PhenoHunt.new(pheno_hunt_params)
    if @pheno_hunt.save
      redirect_to @pheno_hunt, notice: "Hunt created."
    else
      @grows = Grow.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @grows = Grow.order(:name)
  end

  def update
    if @pheno_hunt.update(pheno_hunt_params)
      redirect_to @pheno_hunt, notice: "Hunt updated."
    else
      @grows = Grow.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @pheno_hunt.destroy
    redirect_to pheno_hunts_path, notice: "Hunt deleted."
  end

  def board
    @hunt_plants = @pheno_hunt.pheno_hunt_plants.includes(:plant, pheno_scores: { pheno_score_values: :rubric_trait })

    @scored_plants = @hunt_plants.map do |hp|
      all_values = hp.pheno_scores.flat_map(&:pheno_score_values)
      aggregate = if all_values.any?
                    (all_values.sum { |v| v.score.to_f * (v.rubric_trait&.weight || 1) } / all_values.count).round(2)
                  else
                    0
                  end
      { hunt_plant: hp, plant: hp.plant, score: aggregate, score_count: all_values.count }
    end.sort_by { |r| -r[:score] }
  end

  def compare
    plant_ids = params[:plant_ids] || []
    @hunt_plants = @pheno_hunt.pheno_hunt_plants.includes(:plant, pheno_scores: { pheno_score_values: :rubric_trait }).where(plant_id: plant_ids)
  end

  private

  def set_pheno_hunt
    @pheno_hunt = PhenoHunt.find(params[:id])
  end

  def pheno_hunt_params
    params.require(:pheno_hunt).permit(:name, :grow_id, :status, :notes, :started_at, :completed_at)
  end
end
