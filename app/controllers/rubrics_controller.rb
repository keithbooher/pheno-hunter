class RubricsController < ApplicationController
  before_action :set_rubric, only: [:show, :edit, :update, :destroy]

  def index
    @rubrics = Rubric.includes(:rubric_traits).order(:name)
  end

  def show
  end

  def new
    @rubric = Rubric.new
  end

  def create
    @rubric = Rubric.new(rubric_params)
    if @rubric.save
      redirect_to @rubric, notice: "Rubric created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @rubric.update(rubric_params)
      redirect_to @rubric, notice: "Rubric updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @rubric.destroy
    redirect_to rubrics_path, notice: "Rubric deleted."
  end

  private

  def set_rubric
    @rubric = Rubric.find(params[:id])
  end

  def rubric_params
    params.require(:rubric).permit(:name, :description, :is_default)
  end
end
