class GrowsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create, :update, :destroy]
  before_action :authenticate_user!
  before_action :set_grow, only: [:show, :update, :destroy]

  def index
    @grows = Grow.order(created_at: :desc)
    render json: @grows
  end

  def show
    render json: @grow.as_json.merge(
      environment_logs: @grow.environment_logs.order(logged_at: :desc).limit(20),
      feed_events: @grow.feed_events.order(logged_at: :desc).limit(20),
      training_events: @grow.training_events.order(logged_at: :desc).limit(20),
      plants: @grow.plants.as_json(only: [:id, :name, :plant_code, :status])
    )
  end

  def create
    @grow = Grow.new(grow_params)
    if @grow.save
      render json: @grow, status: :created
    else
      render json: { errors: @grow.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @grow.update(grow_params)
      render json: @grow
    else
      render json: { errors: @grow.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @grow.destroy
    head :no_content
  end

  private

  def set_grow
    @grow = Grow.find(params[:id])
  end

  def grow_params
    params.require(:grow).permit(:name, :status, :medium, :space, :light_type, :start_date, :end_date, :stage, :notes)
  end
end
