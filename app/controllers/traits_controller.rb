class TraitsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [:create, :update, :destroy]
  before_action :authenticate_user!
  before_action :set_trait, only: [:show, :update, :destroy]

  def index
    @traits = Trait.order(:name)
    render json: @traits
  end

  def show
    render json: @trait
  end

  def create
    @trait = Trait.new(trait_params)
    if @trait.save
      render json: @trait, status: :created
    else
      render json: { errors: @trait.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @trait.update(trait_params)
      render json: @trait
    else
      render json: { errors: @trait.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @trait.destroy
    head :no_content
  end

  private

  def set_trait
    @trait = Trait.find(params[:id])
  end

  def trait_params
    permitted = params.require(:trait).permit(:name, :category, :inheritance_type, :description, :allele_notation, :phenotype_map)
    if permitted[:phenotype_map].is_a?(String) && !permitted[:phenotype_map].blank?
      begin
        permitted[:phenotype_map] = JSON.parse(permitted[:phenotype_map])
      rescue JSON::ParserError
      end
    end
    permitted
  end
end
