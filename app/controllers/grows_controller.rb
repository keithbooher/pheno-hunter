class GrowsController < ApplicationController
  before_action :set_grow, only: [:show, :edit, :update, :destroy]

  def index
    @grows = Grow.order(created_at: :desc)
  end

  def show
    @environment_logs = @grow.environment_logs.order(logged_at: :desc).limit(20)
    @feed_events = @grow.feed_events.order(logged_at: :desc).limit(20)
    @training_events = @grow.training_events.order(logged_at: :desc).limit(20)
    @plants = @grow.plants
  end

  def new
    @grow = Grow.new
  end

  def create
    @grow = Grow.new(grow_params)
    if @grow.save
      redirect_to @grow, notice: "Grow created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @grow.update(grow_params)
      redirect_to @grow, notice: "Grow updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @grow.destroy
    redirect_to grows_path, notice: "Grow deleted."
  end

  private

  def set_grow
    @grow = Grow.find(params[:id])
  end

  def grow_params
    params.require(:grow).permit(:name, :status, :medium, :space, :light_type, :start_date, :end_date, :stage, :notes)
  end
end
