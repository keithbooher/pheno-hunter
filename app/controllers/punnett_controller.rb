class PunnettController < ApplicationController
  skip_before_action :verify_authenticity_token
  before_action :authenticate_user!

  def calculate
    plant_a = Plant.find_by(id: params[:plant_a_id])
    plant_b = Plant.find_by(id: params[:plant_b_id])
    trait = Trait.find_by(id: params[:trait_id])

    unless plant_a && plant_b && trait
      render json: { error: 'Missing plant or trait' }, status: :unprocessable_entity
      return
    end

    # Get alleles from genetic profiles or use defaults from trait notation
    profile_a = plant_a.genetic_profile
    profile_b = plant_b.genetic_profile

    expr_a = profile_a&.trait_expressions&.find_by(trait: trait)
    expr_b = profile_b&.trait_expressions&.find_by(trait: trait)

    default_alleles = trait.allele_notation.to_s.split('/').reject(&:blank?)
    default_alleles = ['A', 'a'] if default_alleles.empty?

    alleles_a = parse_alleles(expr_a&.inferred_genotype) || default_alleles
    alleles_b = parse_alleles(expr_b&.inferred_genotype) || default_alleles

    # Ensure we have at least 2 alleles each
    alleles_a = (alleles_a * 2)[0, 2]
    alleles_b = (alleles_b * 2)[0, 2]

    result = PunnettCalculator.monohybrid(alleles_a, alleles_b)

    render json: {
      trait: trait,
      plant_a: plant_a.as_json(only: [:id, :name, :plant_code]).merge(name: plant_a.name || plant_a.plant_code),
      plant_b: plant_b.as_json(only: [:id, :name, :plant_code]).merge(name: plant_b.name || plant_b.plant_code),
      alleles_a: alleles_a,
      alleles_b: alleles_b,
      grid: result[:grid],
      frequency: result[:frequency],
      annotations: build_annotations(trait, result[:frequency])
    }
  end

  private

  def parse_alleles(genotype)
    return nil if genotype.blank?
    return genotype if genotype.is_a?(Array)
    parts = genotype.to_s.split('/').reject(&:blank?)
    parts.empty? ? nil : parts
  end

  def build_annotations(trait, frequency)
    annotations = []
    frequency.each do |genotype, freq|
      pct = (freq * 100).round
      case trait.name
      when 'B-locus (Chemotype)', /chemotype/i
        type = case genotype
        when /B_T\/B_T/ then 'Type I (THC-dominant)'
        when /B_T\/B_D/, /B_D\/B_T/ then 'Type II (mixed THC:CBD)'
        when /B_D\/B_D/ then 'Type III (CBD-dominant)'
        end
        annotations << "#{pct}% of offspring: #{genotype} → #{type}" if type
      when 'Autoflower', /autoflower/i
        pheno = genotype.include?('af/af') ? 'autoflowering' : 'photoperiod'
        annotations << "#{pct}% #{genotype} — will be #{pheno}"
      else
        annotations << "#{pct}% #{genotype}"
      end
    end
    annotations
  end
end
