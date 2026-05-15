# =============================================================================
# PhenoHunter seed data
# =============================================================================

puts "Seeding default user..."
User.find_or_create_by!(email: "keith@phenohunter.local") do |u|
  u.password = "PhenoHunter2026!"
  u.password_confirmation = "PhenoHunter2026!"
end

# -- Default Rubric ----------------------------------------------------------
puts "Seeding default rubric..."
rubric = Rubric.find_or_create_by!(name: "Default Cannabis Pheno Rubric") do |r|
  r.description = "Standard 12-trait scoring rubric for cannabis pheno hunting"
  r.is_default = true
end

rubric_traits = [
  ["Structure", "veg", 1.0],
  ["Stretch ratio", "flower", 1.0],
  ["Bud density", "flower", 1.5],
  ["Trichome coverage", "harvest", 1.5],
  ["Nose / terpene intensity", "cure", 2.0],
  ["Nose complexity", "cure", 1.5],
  ["Bag appeal", "cure", 1.0],
  ["Yield per plant", "harvest", 1.5],
  ["Leaf-to-calyx ratio", "flower", 1.0],
  ["Vigor / health", "veg", 1.0],
  ["Ease of grow", "veg+flower", 0.5],
  ["Effect / potency", "cure", 2.0]
]

rubric_traits.each do |name, stage, weight|
  RubricTrait.find_or_create_by!(rubric: rubric, trait_name: name) do |rt|
    rt.stage = stage
    rt.weight = weight
    rt.description = "1-5 score for #{name.downcase} during #{stage}"
  end
end

# -- Trait catalog -----------------------------------------------------------
puts "Seeding trait catalog..."

trait_data = [
  {
    name: "B-locus (chemotype)",
    category: "cannabinoid",
    inheritance_type: "codominant",
    allele_notation: "B_T / B_D",
    phenotype_map: {
      "B_T/B_T" => "Type I (THC-dominant)",
      "B_T/B_D" => "Type II (1:1 mixed)",
      "B_D/B_T" => "Type II (1:1 mixed)",
      "B_D/B_D" => "Type III (CBD-dominant)"
    },
    description: "Codominant Mendelian locus controlling cannabinoid type."
  },
  {
    name: "Autoflower",
    category: "agronomic",
    inheritance_type: "mendelian_recessive",
    allele_notation: "Af / af",
    phenotype_map: {
      "Af/Af" => "Photoperiod",
      "Af/af" => "Photoperiod (carrier)",
      "af/Af" => "Photoperiod (carrier)",
      "af/af" => "Autoflower"
    },
    description: "Autoflowering is a recessive trait — both parents must carry."
  },
  {
    name: "Purple expression",
    category: "color",
    inheritance_type: "mendelian_recessive",
    allele_notation: "P / p",
    phenotype_map: {
      "P/P" => "Green",
      "P/p" => "Green (carrier)",
      "p/P" => "Green (carrier)",
      "p/p" => "Purple"
    },
    description: "Anthocyanin (purple) expression with environmental modifiers."
  },
  { name: "Flowering time", category: "agronomic", inheritance_type: "polygenic", description: "Polygenic — controlled by multiple QTLs." },
  { name: "Yield potential", category: "agronomic", inheritance_type: "polygenic", description: "Heavily polygenic + environmental." },
  { name: "Plant structure", category: "morphology", inheritance_type: "polygenic", description: "Height, internode spacing, branching habit." },
  { name: "Terpene intensity", category: "terpene", inheritance_type: "polygenic", description: "Controlled by TPS gene cluster." },
  { name: "Sex determination (XX/XY)", category: "sex", inheritance_type: "chromosomal", description: "X/Y chromosomal with epigenetic stress override." },
  { name: "Total THC %", category: "cannabinoid", inheritance_type: "polygenic", description: "Quantity is polygenic; ratio is Mendelian (B-locus)." },
  { name: "Mold/pest resistance", category: "resistance", inheritance_type: "polygenic", description: "Resilience to PM, bud rot, mites." }
]

trait_data.each do |td|
  Trait.find_or_create_by!(name: td[:name]) do |t|
    t.category = td[:category]
    t.inheritance_type = td[:inheritance_type]
    t.allele_notation = td[:allele_notation]
    t.phenotype_map = td[:phenotype_map]
    t.description = td[:description]
  end
end

# -- Strains -----------------------------------------------------------------
puts "Seeding strains..."
strains_data = [
  { name: "OG Kush",       breeder: "Unknown",     generation: "IBL",  chemotype: "Type I" },
  { name: "Blue Dream",    breeder: "Unknown",     generation: "F4",   chemotype: "Type I" },
  { name: "Durban Poison", breeder: "Landrace",    generation: "IBL",  chemotype: "Type I" },
  { name: "GSC",           breeder: "Cookies Fam", generation: "F2",   chemotype: "Type I" },
  { name: "Zkittlez",      breeder: "3rd Gen",     generation: "F2",   chemotype: "Type I" }
]
strains_data.each do |sd|
  Strain.find_or_create_by!(name: sd[:name]) do |s|
    s.breeder = sd[:breeder]
    s.generation = sd[:generation]
    s.chemotype = sd[:chemotype]
    s.autoflower = false
    s.feminized = true
  end
end

og_kush = Strain.find_by(name: "OG Kush")
blue_dream = Strain.find_by(name: "Blue Dream")

# -- Cross + seed batch ------------------------------------------------------
puts "Seeding demo cross..."
cross = Cross.find_or_create_by!(name: "OG Kush × Blue Dream — F1") do |c|
  c.mother_strain = og_kush
  c.father_strain = blue_dream
  c.generation = "F1"
  c.cross_date = Date.today - 90
  c.seed_count = 12
  c.status = "complete"
  c.intent_tags = "high yield, strong nose"
  c.notes = "First-generation hybrid for pheno hunting."
end

seed_batch = SeedBatch.find_or_create_by!(cross: cross, batch_code: "OGBD-F1-001") do |sb|
  sb.seed_count = 12
  sb.germination_date = Date.today - 60
  sb.notes = "12 seeds germinated, all viable."
end

# -- Grow --------------------------------------------------------------------
puts "Seeding demo grow..."
grow = Grow.find_or_create_by!(name: "OG×BD Hunt — Tent 1") do |g|
  g.status = "active"
  g.medium = "coco"
  g.space = "4x4 tent"
  g.light_type = "LED 600W"
  g.start_date = Date.today - 60
  g.stage = "mid_flower"
  g.notes = "12-plant pheno hunt grow."
end

# Environment + feed seed examples
3.times do |i|
  EnvironmentLog.find_or_create_by!(grow: grow, logged_at: Time.now - (i * 7).days) do |e|
    e.stage = "mid_flower"
    e.temp_day = 78
    e.temp_night = 68
    e.rh_day = 50
    e.rh_night = 55
    e.ppfd = 800
    e.dli = 38
    e.photoperiod = "12/12"
    e.co2_ppm = 1000
    e.ph_water = 6.0
    e.ec_water = 1.8
  end
end

2.times do |i|
  FeedEvent.find_or_create_by!(grow: grow, logged_at: Time.now - (i * 3).days) do |f|
    f.stage = "mid_flower"
    f.feed_type = "Athena Bloom A+B"
    f.water_volume_l = 4
    f.ph_in = 6.0
    f.ph_out = 6.2
    f.ec_in = 1.8
    f.ec_out = 2.1
    f.runoff_volume_l = 0.8
    f.plant_ids = []
  end
end

# -- Plants for the hunt -----------------------------------------------------
puts "Seeding demo plants..."
plants = (1..12).map do |i|
  Plant.find_or_create_by!(plant_code: "OGBD-#{format('%02d', i)}") do |p|
    p.name = "OG×BD #{format('%02d', i)}"
    p.strain = og_kush
    p.seed_batch = seed_batch
    p.status = "flowering"
    p.sex = "female"
    p.observed_sex = "female"
    p.born_on = Date.today - 60
    p.is_keeper = false
  end
end

plants.each do |p|
  GrowPlant.find_or_create_by!(grow: grow, plant: p)
end

# -- Pheno Hunt --------------------------------------------------------------
puts "Seeding pheno hunt..."
hunt = PhenoHunt.find_or_create_by!(name: "OG×BD F1 Hunt #1", grow: grow) do |h|
  h.status = "scoring"
  h.started_at = Date.today - 50
  h.notes = "Hunting for keepers among 12 F1 sibs."
end

plants.each_with_index do |p, idx|
  PhenoHuntPlant.find_or_create_by!(pheno_hunt: hunt, plant: p) do |hp|
    hp.status = idx < 8 ? "active" : "candidate"
  end
end

# -- Partial scoring ---------------------------------------------------------
puts "Seeding partial scores..."
default_rubric = Rubric.find_by(is_default: true)
rubric_trait_list = default_rubric.rubric_traits.to_a

# Score the first 6 plants partially
hunt.pheno_hunt_plants.includes(:plant).first(6).each_with_index do |hp, idx|
  next if hp.pheno_scores.any?

  # Mid-flower score
  ps = PhenoScore.create!(pheno_hunt_plant: hp, rubric: default_rubric, stage: "mid_flower",
                          scored_at: Date.today - 14, notes: "Mid-flower checkpoint")

  # Higher scores for first few plants (descending quality)
  base = 5 - (idx * 0.5)
  rubric_trait_list.first(8).each do |rt|
    score = [(base + rand(-1.0..0.5)).round, 1, 5].sort[1]
    PhenoScoreValue.create!(pheno_score: ps, rubric_trait: rt, score: score.to_i, notes: "")
  end
end

# -- Genetic profile for one keeper-candidate -------------------------------
puts "Seeding genetic profile..."
keeper_candidate = plants.first
keeper_candidate.update!(is_keeper: true, keeper_name: "OG×BD-01 'First Light'")
gp = GeneticProfile.find_or_create_by!(plant: keeper_candidate) do |g|
  g.stability_score = 0.75
  g.notes = "Tentative profile from observed phenotypes; refine via test cross."
end

b_locus = Trait.find_by(name: "B-locus (chemotype)")
TraitExpression.find_or_create_by!(genetic_profile: gp, trait: b_locus) do |te|
  te.observed_phenotype = "Type II (1:1 mixed)"
  te.inferred_genotype = "B_T/B_D"
  te.confidence = "observed"
  te.expressed_at = Date.today - 7
end

puts "Done. Seed data summary:"
puts "  Strains: #{Strain.count}"
puts "  Traits:  #{Trait.count}"
puts "  Plants:  #{Plant.count}"
puts "  Grows:   #{Grow.count}"
puts "  Hunts:   #{PhenoHunt.count}"
puts "  Crosses: #{Cross.count}"
puts "  Rubrics: #{Rubric.count} (#{RubricTrait.count} traits)"
puts ""
puts "Login: keith@phenohunter.local / PhenoHunter2026!"
