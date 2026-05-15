class StrainsController < ApplicationController
  before_action :set_strain, only: [:show, :edit, :update, :destroy]

  def index
    @strains = Strain.order(name: :asc)
  end

  def show
  end

  def new
    @strain = Strain.new
  end

  def create
    @strain = Strain.new(strain_params)
    if @strain.save
      redirect_to @strain, notice: "Strain created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @strain.update(strain_params)
      redirect_to @strain, notice: "Strain updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @strain.destroy
    redirect_to strains_path, notice: "Strain deleted."
  end

  private

  def set_strain
    @strain = Strain.find(params[:id])
  end

  def strain_params
    params.require(:strain).permit(:name, :breeder, :generation, :chemotype, :notes, :autoflower, :feminized, :tags)
  end
end
