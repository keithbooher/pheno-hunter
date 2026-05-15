module ApplicationHelper
  GENOTYPE_COLORS = {
    "B_T/B_T" => "bg-green-200",
    "B_D/B_D" => "bg-purple-200",
    "B_T/B_D" => "bg-yellow-200",
    "B_D/B_T" => "bg-yellow-200"
  }.freeze

  def genotype_color(genotype)
    return "bg-gray-100" if genotype.blank?
    GENOTYPE_COLORS[genotype] || stable_color_for(genotype)
  end

  def stable_color_for(key)
    palette = %w[bg-blue-100 bg-pink-100 bg-green-100 bg-yellow-100 bg-purple-100 bg-orange-100 bg-teal-100 bg-red-100]
    palette[key.hash.abs % palette.length]
  end
end
