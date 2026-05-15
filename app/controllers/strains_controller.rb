class StrainsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create, :update, :destroy]
  before_action :authenticate_user!
  before_action :set_strain, only: [:show, :update, :destroy]

  def index
    @strains = Strain.order(name: :asc)
    render json: @strains
  end

  def show
    render json: @strain
  end

  def create
    @strain = Strain.new(strain_params)
    if @strain.save
      render json: @strain, status: :created
    else
      render json: { errors: @strain.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @strain.update(strain_params)
      render json: @strain
    else
      render json: { errors: @strain.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @strain.destroy
    head :no_content
  end

  private

  def set_strain
    @strain = Strain.find(params[:id])
  end

  def strain_params
    params.require(:strain).permit(:name, :breeder, :generation, :chemotype, :notes, :autoflower, :feminized, :tags)
  end
end
