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

ActiveRecord::Schema[7.2].define(version: 2026_11_28_200000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "active_storage_attachments", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "alerts", force: :cascade do |t|
    t.bigint "neighborhood_id", null: false
    t.string "kind"
    t.string "level"
    t.date "starts_on"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["neighborhood_id"], name: "index_alerts_on_neighborhood_id"
  end

  create_table "checklist_items", force: :cascade do |t|
    t.string "name", null: false
    t.integer "position", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_checklist_items_on_name", unique: true
    t.index ["position"], name: "index_checklist_items_on_position"
    t.check_constraint "\"position\" >= 0", name: "checklist_items_position_non_negative"
  end

  create_table "checks", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "checklist_item_id", null: false
    t.bigint "alert_id", null: false
    t.boolean "checked", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["alert_id"], name: "index_checks_on_alert_id"
    t.index ["checklist_item_id"], name: "index_checks_on_checklist_item_id"
    t.index ["user_id", "checklist_item_id", "alert_id"], name: "index_checks_on_user_item_alert", unique: true
    t.index ["user_id"], name: "index_checks_on_user_id"
  end

  create_table "demo_runs", force: :cascade do |t|
    t.bigint "neighborhood_id", null: false
    t.date "date", null: false
    t.bigint "alert_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["alert_id"], name: "index_demo_runs_on_alert_id"
    t.index ["neighborhood_id", "date"], name: "index_demo_runs_on_neighborhood_id_and_date", unique: true
    t.index ["neighborhood_id"], name: "index_demo_runs_on_neighborhood_id"
  end

  create_table "forecast_runs", force: :cascade do |t|
    t.boolean "success", default: false, null: false
    t.text "message"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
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

  create_table "help_offers", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "help_request_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["help_request_id"], name: "index_help_offers_on_help_request_id"
    t.index ["user_id", "help_request_id"], name: "index_help_offers_on_user_id_and_help_request_id", unique: true
    t.index ["user_id"], name: "index_help_offers_on_user_id"
  end

  create_table "help_requests", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "kind", null: false
    t.text "description", null: false
    t.float "latitude", null: false
    t.float "longitude", null: false
    t.boolean "share_phone", default: false, null: false
    t.string "status", default: "open", null: false
    t.integer "help_offers_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["status"], name: "index_help_requests_on_status"
    t.index ["user_id"], name: "index_help_requests_on_user_id"
  end

  create_table "neighborhoods", force: :cascade do |t|
    t.string "name"
    t.float "latitude"
    t.float "longitude"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "posts", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "neighborhood_id", null: false
    t.string "street"
    t.text "content", null: false
    t.boolean "hidden", default: false, null: false
    t.integer "reports_count", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["neighborhood_id"], name: "index_posts_on_neighborhood_id"
    t.index ["user_id"], name: "index_posts_on_user_id"
  end

  create_table "push_subscriptions", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "endpoint", null: false
    t.string "p256dh", null: false
    t.string "auth", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["endpoint"], name: "index_push_subscriptions_on_endpoint", unique: true
    t.index ["user_id"], name: "index_push_subscriptions_on_user_id"
  end

  create_table "reports", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "post_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["post_id"], name: "index_reports_on_post_id"
    t.index ["user_id", "post_id"], name: "index_reports_on_user_id_and_post_id", unique: true
    t.index ["user_id"], name: "index_reports_on_user_id"
  end

  create_table "shelters", force: :cascade do |t|
    t.string "name", null: false
    t.string "address", null: false
    t.decimal "latitude", precision: 10, scale: 6, null: false
    t.decimal "longitude", precision: 10, scale: 6, null: false
    t.string "phone"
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

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "alerts", "neighborhoods"
  add_foreign_key "checks", "alerts"
  add_foreign_key "checks", "checklist_items"
  add_foreign_key "checks", "users"
  add_foreign_key "demo_runs", "alerts", on_delete: :nullify
  add_foreign_key "demo_runs", "neighborhoods", on_delete: :cascade
  add_foreign_key "forecasts", "neighborhoods"
  add_foreign_key "help_offers", "help_requests", on_delete: :cascade
  add_foreign_key "help_offers", "users", on_delete: :cascade
  add_foreign_key "help_requests", "users", on_delete: :cascade
  add_foreign_key "posts", "neighborhoods"
  add_foreign_key "posts", "users"
  add_foreign_key "push_subscriptions", "users"
  add_foreign_key "reports", "posts"
  add_foreign_key "reports", "users"
  add_foreign_key "users", "neighborhoods"
end
