class RubricsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create, :update, :destroy]
  before_action :authenticate_user!
  before_action :set_rubric, only: [:show, :update, :destroy]

  def index
    @rubrics = Rubric.includes(:rubric_traits).order(:name)
    render json: @rubrics.as_json(include: :rubric_traits)
  end

  def show
    render json: @rubric.as_json(include: :rubric_traits)
  end

  def create
    @rubric = Rubric.new(rubric_params)
    if @rubric.save
      render json: @rubric, status: :created
    else
      render json: { errors: @rubric.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @rubric.update(rubric_params)
      render json: @rubric
    else
      render json: { errors: @rubric.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @rubric.destroy
    head :no_content
  end

  private

  def set_rubric
    @rubric = Rubric.find(params[:id])
  end

  def rubric_params
    params.require(:rubric).permit(:name, :description, :is_default)
  end
end
