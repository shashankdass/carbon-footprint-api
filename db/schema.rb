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

ActiveRecord::Schema[8.0].define(version: 2025_07_19_180224) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "alternative_products", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.string "name"
    t.string "category"
    t.text "description"
    t.decimal "co2_emissions_kg"
    t.decimal "improvement_percentage"
    t.string "image_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_alternative_products_on_product_id"
  end

  create_table "life_cycle_assessments", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.decimal "co2_emissions_kg"
    t.decimal "water_use_liters"
    t.decimal "land_use_m2"
    t.decimal "waste_generated_kg"
    t.decimal "global_warming_potential"
    t.decimal "eutrophication_potential"
    t.decimal "acidification_potential"
    t.decimal "human_toxicity_index"
    t.jsonb "raw_material_data"
    t.jsonb "manufacturing_data"
    t.jsonb "distribution_data"
    t.jsonb "use_phase_data"
    t.jsonb "end_of_life_data"
    t.jsonb "assumptions"
    t.jsonb "conclusion"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_life_cycle_assessments_on_product_id"
  end

  create_table "products", force: :cascade do |t|
    t.string "name"
    t.string "category"
    t.string "barcode"
    t.text "description"
    t.string "image_url"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "scan_histories", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.datetime "scanned_at"
    t.string "user_ip"
    t.text "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_scan_histories_on_product_id"
  end

  add_foreign_key "alternative_products", "products"
  add_foreign_key "life_cycle_assessments", "products"
  add_foreign_key "scan_histories", "products"
end
