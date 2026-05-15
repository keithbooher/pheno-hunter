# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.0].define(version: 2026_05_15_150249) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "crosses", force: :cascade do |t|
    t.string "name"
    t.date "cross_date"
    t.string "generation"
    t.integer "mother_strain_id"
    t.integer "father_strain_id"
    t.string "intent_tags"
    t.text "notes"
    t.integer "seed_count"
    t.string "status"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "environment_logs", force: :cascade do |t|
    t.bigint "grow_id", null: false
    t.datetime "logged_at"
    t.string "stage"
    t.decimal "ppfd"
    t.decimal "dli"
    t.string "photoperiod"
    t.decimal "temp_day"
    t.decimal "temp_night"
    t.decimal "rh_day"
    t.decimal "rh_night"
    t.integer "co2_ppm"
    t.decimal "vpd"
    t.decimal "ph_water"
    t.decimal "ec_water"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["grow_id"], name: "index_environment_logs_on_grow_id"
  end

  create_table "feed_events", force: :cascade do |t|
    t.bigint "grow_id", null: false
    t.datetime "logged_at"
    t.string "stage"
    t.string "feed_type"
    t.decimal "water_volume_l"
    t.decimal "ph_in"
    t.decimal "ph_out"
    t.decimal "ec_in"
    t.decimal "ec_out"
    t.decimal "runoff_volume_l"
    t.text "notes"
    t.jsonb "plant_ids"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["grow_id"], name: "index_feed_events_on_grow_id"
  end

  create_table "feed_products", force: :cascade do |t|
    t.bigint "feed_event_id", null: false
    t.string "brand"
    t.string "line_name"
    t.string "product_name"
    t.decimal "dose_ml_per_l"
    t.decimal "dose_g_per_l"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["feed_event_id"], name: "index_feed_products_on_feed_event_id"
  end

  create_table "genetic_profiles", force: :cascade do |t|
    t.bigint "plant_id", null: false
    t.text "notes"
    t.decimal "stability_score"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["plant_id"], name: "index_genetic_profiles_on_plant_id"
  end

  create_table "grow_plants", force: :cascade do |t|
    t.bigint "grow_id", null: false
    t.bigint "plant_id", null: false
    t.string "position"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["grow_id"], name: "index_grow_plants_on_grow_id"
    t.index ["plant_id"], name: "index_grow_plants_on_plant_id"
  end

  create_table "grows", force: :cascade do |t|
    t.string "name"
    t.string "status"
    t.string "medium"
    t.string "space"
    t.string "light_type"
    t.date "start_date"
    t.date "end_date"
    t.string "stage"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "pheno_hunt_plants", force: :cascade do |t|
    t.bigint "pheno_hunt_id", null: false
    t.bigint "plant_id", null: false
    t.string "status"
    t.text "cull_reason"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pheno_hunt_id"], name: "index_pheno_hunt_plants_on_pheno_hunt_id"
    t.index ["plant_id"], name: "index_pheno_hunt_plants_on_plant_id"
  end

  create_table "pheno_hunts", force: :cascade do |t|
    t.string "name"
    t.bigint "grow_id", null: false
    t.string "status"
    t.text "notes"
    t.date "started_at"
    t.date "completed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["grow_id"], name: "index_pheno_hunts_on_grow_id"
  end

  create_table "pheno_score_values", force: :cascade do |t|
    t.bigint "pheno_score_id", null: false
    t.bigint "rubric_trait_id", null: false
    t.integer "score"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pheno_score_id"], name: "index_pheno_score_values_on_pheno_score_id"
    t.index ["rubric_trait_id"], name: "index_pheno_score_values_on_rubric_trait_id"
  end

  create_table "pheno_scores", force: :cascade do |t|
    t.bigint "pheno_hunt_plant_id", null: false
    t.bigint "rubric_id", null: false
    t.string "stage"
    t.date "scored_at"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["pheno_hunt_plant_id"], name: "index_pheno_scores_on_pheno_hunt_plant_id"
    t.index ["rubric_id"], name: "index_pheno_scores_on_rubric_id"
  end

  create_table "plants", force: :cascade do |t|
    t.string "name"
    t.string "plant_code"
    t.string "sex"
    t.string "observed_sex"
    t.string "status"
    t.integer "strain_id"
    t.integer "seed_batch_id"
    t.integer "mother_id"
    t.integer "father_id"
    t.boolean "is_keeper"
    t.string "keeper_name"
    t.date "born_on"
    t.date "harvested_on"
    t.text "notes"
    t.string "tags"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "predictions", force: :cascade do |t|
    t.string "name"
    t.integer "plant_a_id"
    t.integer "plant_b_id"
    t.integer "cross_id"
    t.jsonb "trait_ids"
    t.jsonb "result"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "rubric_traits", force: :cascade do |t|
    t.bigint "rubric_id", null: false
    t.string "trait_name"
    t.decimal "weight"
    t.text "description"
    t.string "stage"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["rubric_id"], name: "index_rubric_traits_on_rubric_id"
  end

  create_table "rubrics", force: :cascade do |t|
    t.string "name"
    t.text "description"
    t.boolean "is_default"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "seed_batches", force: :cascade do |t|
    t.bigint "cross_id", null: false
    t.string "batch_code"
    t.integer "seed_count"
    t.date "germination_date"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["cross_id"], name: "index_seed_batches_on_cross_id"
  end

  create_table "strains", force: :cascade do |t|
    t.string "name"
    t.string "breeder"
    t.string "generation"
    t.string "chemotype"
    t.text "notes"
    t.boolean "autoflower"
    t.boolean "feminized"
    t.string "tags"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "training_events", force: :cascade do |t|
    t.bigint "grow_id", null: false
    t.bigint "plant_id", null: false
    t.datetime "logged_at"
    t.string "technique"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["grow_id"], name: "index_training_events_on_grow_id"
    t.index ["plant_id"], name: "index_training_events_on_plant_id"
  end

  create_table "trait_expressions", force: :cascade do |t|
    t.bigint "genetic_profile_id", null: false
    t.bigint "trait_id", null: false
    t.string "observed_phenotype"
    t.string "inferred_genotype"
    t.string "confidence"
    t.text "notes"
    t.date "expressed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["genetic_profile_id"], name: "index_trait_expressions_on_genetic_profile_id"
    t.index ["trait_id"], name: "index_trait_expressions_on_trait_id"
  end

  create_table "traits", force: :cascade do |t|
    t.string "name"
    t.string "category"
    t.string "inheritance_type"
    t.text "description"
    t.string "allele_notation"
    t.jsonb "phenotype_map"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "environment_logs", "grows"
  add_foreign_key "feed_events", "grows"
  add_foreign_key "feed_products", "feed_events"
  add_foreign_key "genetic_profiles", "plants"
  add_foreign_key "grow_plants", "grows"
  add_foreign_key "grow_plants", "plants"
  add_foreign_key "pheno_hunt_plants", "pheno_hunts"
  add_foreign_key "pheno_hunt_plants", "plants"
  add_foreign_key "pheno_hunts", "grows"
  add_foreign_key "pheno_score_values", "pheno_scores"
  add_foreign_key "pheno_score_values", "rubric_traits"
  add_foreign_key "pheno_scores", "pheno_hunt_plants"
  add_foreign_key "pheno_scores", "rubrics"
  add_foreign_key "rubric_traits", "rubrics"
  add_foreign_key "seed_batches", "crosses"
  add_foreign_key "training_events", "grows"
  add_foreign_key "training_events", "plants"
  add_foreign_key "trait_expressions", "genetic_profiles"
  add_foreign_key "trait_expressions", "traits"
end
