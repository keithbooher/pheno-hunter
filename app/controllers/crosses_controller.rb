class CrossesController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create, :update, :destroy]
  before_action :authenticate_user!
  before_action :set_cross, only: [:show, :update, :destroy]

  def index
    @crosses = Cross.order(created_at: :desc)
    render json: @crosses
  end

  def show
    render json: @cross.as_json.merge(
      seed_batches: @cross.seed_batches,
      predictions: @cross.predictions
    )
  end

  def create
    @cross = Cross.new(cross_params)
    if @cross.save
      render json: @cross, status: :created
    else
      render json: { errors: @cross.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @cross.update(cross_params)
      render json: @cross
    else
      render json: { errors: @cross.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @cross.destroy
    head :no_content
  end

  private

  def set_cross
    @cross = Cross.find(params[:id])
  end

  def cross_params
    params.require(:cross).permit(:name, :cross_date, :generation, :mother_strain_id, :father_strain_id,
                                   :intent_tags, :notes, :seed_count, :status)
  end
end
