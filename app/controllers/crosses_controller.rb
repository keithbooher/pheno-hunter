class CrossesController < ApplicationController
  before_action :set_cross, only: [:show, :edit, :update, :destroy]

  def index
    @crosses = Cross.order(created_at: :desc)
  end

  def show
    @seed_batches = @cross.seed_batches
    @predictions = @cross.predictions
  end

  def new
    @cross = Cross.new
    @strains = Strain.order(:name)
  end

  def create
    @cross = Cross.new(cross_params)
    if @cross.save
      redirect_to @cross, notice: "Cross created."
    else
      @strains = Strain.order(:name)
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @strains = Strain.order(:name)
  end

  def update
    if @cross.update(cross_params)
      redirect_to @cross, notice: "Cross updated."
    else
      @strains = Strain.order(:name)
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @cross.destroy
    redirect_to crosses_path, notice: "Cross deleted."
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
