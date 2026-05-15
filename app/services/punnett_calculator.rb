class PunnettCalculator
  # Simple Mendelian cross for one locus
  # parent_a_alleles: ["B_T", "B_D"]  (two alleles)
  # parent_b_alleles: ["B_T", "B_T"]
  def self.monohybrid(parent_a_alleles, parent_b_alleles)
    combinations = parent_a_alleles.product(parent_b_alleles)
    results = combinations.map do |allele_a, allele_b|
      sorted = [allele_a, allele_b].sort
      { genotype: "#{sorted[0]}/#{sorted[1]}", allele_a: allele_a, allele_b: allele_b }
    end

    # Reshape into a 2x2 grid
    grid = [
      [results[0], results[1]],
      [results[2], results[3]]
    ]

    frequency = results.group_by { |r| r[:genotype] }.transform_values { |v| v.count.to_f / results.count }
    { grid: grid, results: results, frequency: frequency, size: 2,
      parent_a_alleles: parent_a_alleles, parent_b_alleles: parent_b_alleles }
  end

  # Dihybrid cross
  def self.dihybrid(trait_a_data, trait_b_data)
    gametes_a = gametes(trait_a_data[:parent_a], trait_a_data[:parent_b])
    gametes_b = gametes(trait_b_data[:parent_a], trait_b_data[:parent_b])

    grid_cells = gametes_a.product(gametes_b).map do |ga, gb|
      {
        trait_a: "#{[ga[0], gb[0]].sort.join('/')}",
        trait_b: "#{[ga[1], gb[1]].sort.join('/')}",
      }
    end

    { grid: grid_cells, gametes_a: gametes_a, gametes_b: gametes_b }
  end

  # Map a genotype to a phenotype using a phenotype_map jsonb
  def self.phenotype_for(genotype, phenotype_map)
    return nil unless phenotype_map.is_a?(Hash)
    phenotype_map[genotype] || phenotype_map[genotype.split('/').reverse.join('/')]
  end

  def self.gametes(parent_a_alleles, parent_b_alleles)
    # produce list of pairs of [a-allele, b-allele] (gametes from a dihybrid)
    parent_a_alleles.product(parent_b_alleles).uniq
  end
end
