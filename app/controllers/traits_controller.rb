class TraitsController < ApplicationController
  before_action :set_trait, only: [:show, :edit, :update, :destroy]

  def index
    @traits = Trait.order(:name)
  end

  def show
  end

  def new
    @trait = Trait.new
  end

  def create
    @trait = Trait.new(trait_params)
    if @trait.save
      redirect_to @trait, notice: "Trait created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @trait.update(trait_params)
      redirect_to @trait, notice: "Trait updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @trait.destroy
    redirect_to traits_path, notice: "Trait deleted."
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
