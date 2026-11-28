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

ActiveRecord::Schema[7.2].define(version: 2026_11_28_161950) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "alerts", force: :cascade do |t|
    t.bigint "neighborhood_id", null: false
    t.string "kind"
    t.string "level"
    t.date "starts_on"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["neighborhood_id"], name: "index_alerts_on_neighborhood_id"
  end

  create_table "forecasts", force: :cascade do |t|
    t.bigint "neighborhood_id", null: false
    t.date "date"
    t.integer "rain_probability"
    t.float "rain_mm"
    t.float "temp_min"
    t.float "temp_max"
    t.float "wind_kmh"
    t.string "level", default: "verde"
    t.datetime "fetched_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["neighborhood_id", "date"], name: "index_forecasts_on_neighborhood_id_and_date", unique: true
    t.index ["neighborhood_id"], name: "index_forecasts_on_neighborhood_id"
  end

  create_table "neighborhoods", force: :cascade do |t|
    t.string "name"
    t.float "latitude"
    t.float "longitude"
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
    t.string "username"
    t.string "phone"
    t.string "cep"
    t.string "street"
    t.bigint "neighborhood_id"
    t.string "risk_area"
    t.boolean "vulnerable_people", default: false
    t.boolean "place_to_go", default: false
    t.boolean "admin", default: false, null: false
    t.index "lower((username)::text)", name: "index_users_on_lower_username", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["neighborhood_id"], name: "index_users_on_neighborhood_id"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "alerts", "neighborhoods"
  add_foreign_key "forecasts", "neighborhoods"
  add_foreign_key "users", "neighborhoods"
end
