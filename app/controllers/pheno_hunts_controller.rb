class PhenoHuntsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create, :update, :destroy]
  before_action :authenticate_user!
  before_action :set_pheno_hunt, only: [:show, :update, :destroy, :board, :compare]

  def index
    @pheno_hunts = PhenoHunt.includes(:grow).order(created_at: :desc)
    render json: @pheno_hunts
  end

  def show
    @hunt_plants = @pheno_hunt.pheno_hunt_plants.includes(:plant)
    render json: @pheno_hunt.as_json.merge(
      hunt_plants: @hunt_plants.as_json(include: { plant: { only: [:id, :name, :plant_code, :status] } })
    )
  end

  def create
    @pheno_hunt = PhenoHunt.new(pheno_hunt_params)
    if @pheno_hunt.save
      render json: @pheno_hunt, status: :created
    else
      render json: { errors: @pheno_hunt.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @pheno_hunt.update(pheno_hunt_params)
      render json: @pheno_hunt
    else
      render json: { errors: @pheno_hunt.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @pheno_hunt.destroy
    head :no_content
  end

  def board
    hunt_plants = @pheno_hunt.pheno_hunt_plants.includes(:plant, pheno_scores: { pheno_score_values: :rubric_trait })

    scored = hunt_plants.map do |hp|
      all_values = hp.pheno_scores.flat_map(&:pheno_score_values)
      aggregate = all_values.any? ?
        (all_values.sum { |v| v.score.to_f * (v.rubric_trait&.weight || 1) } / all_values.count).round(2) : 0
      {
        id: hp.id,
        plant: hp.plant.as_json(only: [:id, :name, :plant_code, :status]),
        status: hp.status,
        aggregate_score: aggregate,
        scores: hp.pheno_scores.map { |s|
          { stage: s.stage, values: s.pheno_score_values.map { |v| { trait: v.rubric_trait&.trait_name, score: v.score } } }
        }
      }
    end.sort_by { |r| -r[:aggregate_score] }

    render json: { hunt: @pheno_hunt, plants: scored }
  end

  def compare
    plant_ids = params[:plant_ids] || []
    hunt_plants = @pheno_hunt.pheno_hunt_plants
      .includes(:plant, pheno_scores: { pheno_score_values: :rubric_trait })
      .where(plant_id: plant_ids)
    render json: { hunt: @pheno_hunt, plants: hunt_plants.as_json(include: [:plant, :pheno_scores]) }
  end

  private

  def set_pheno_hunt
    @pheno_hunt = PhenoHunt.find(params[:id])
  end

  def pheno_hunt_params
    params.require(:pheno_hunt).permit(:name, :grow_id, :status, :notes, :started_at, :completed_at)
  end
end
