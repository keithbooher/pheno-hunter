class PunnettController < ApplicationController
  def index
    @plants = Plant.order(:name)
    @traits = Trait.order(:name)
  end

  def calculate
    @trait = Trait.find_by(id: params[:trait_id])
    @plant_a = Plant.find_by(id: params[:plant_a_id])
    @plant_b = Plant.find_by(id: params[:plant_b_id])
    @plants = Plant.order(:name)
    @traits = Trait.order(:name)

    parent_a_alleles = (params[:parent_a_alleles] || "").split(/[\s,\/]+/).reject(&:blank?)
    parent_b_alleles = (params[:parent_b_alleles] || "").split(/[\s,\/]+/).reject(&:blank?)

    # default to B_T/B_D x B_T/B_T if nothing provided
    parent_a_alleles = %w[B_T B_D] if parent_a_alleles.empty?
    parent_b_alleles = %w[B_T B_T] if parent_b_alleles.empty?

    @parent_a_alleles = parent_a_alleles[0, 2]
    @parent_b_alleles = parent_b_alleles[0, 2]
    @result = PunnettCalculator.monohybrid(@parent_a_alleles, @parent_b_alleles)
    @phenotype_map = (@trait&.phenotype_map.is_a?(Hash) ? @trait.phenotype_map : nil) || default_phenotype_map

    render :index
  end

  private

  def default_phenotype_map
    {
      "B_T/B_T" => "Type I (THC-dominant)",
      "B_D/B_T" => "Type II (1:1 mixed)",
      "B_T/B_D" => "Type II (1:1 mixed)",
      "B_D/B_D" => "Type III (CBD-dominant)"
    }
  end
end
