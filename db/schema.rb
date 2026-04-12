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

ActiveRecord::Schema[8.1].define(version: 2026_04_12_105743) do
  create_table "attendances", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "meetup_id", null: false
    t.string "status", default: "going", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["meetup_id", "user_id"], name: "index_attendances_on_meetup_id_and_user_id", unique: true
    t.index ["meetup_id"], name: "index_attendances_on_meetup_id"
    t.index ["user_id"], name: "index_attendances_on_user_id"
  end

  create_table "cellar_entries", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "holder_id", null: false
    t.integer "quantity", default: 1, null: false
    t.datetime "updated_at", null: false
    t.integer "wine_club_id", null: false
    t.integer "wine_id", null: false
    t.index ["holder_id"], name: "index_cellar_entries_on_holder_id"
    t.index ["wine_club_id"], name: "index_cellar_entries_on_wine_club_id"
    t.index ["wine_id"], name: "index_cellar_entries_on_wine_id"
  end

  create_table "meetup_hosts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "meetup_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["meetup_id", "user_id"], name: "index_meetup_hosts_on_meetup_id_and_user_id", unique: true
    t.index ["meetup_id"], name: "index_meetup_hosts_on_meetup_id"
    t.index ["user_id"], name: "index_meetup_hosts_on_user_id"
  end

  create_table "meetup_wines", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "meetup_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.integer "wine_id", null: false
    t.index ["meetup_id", "user_id", "wine_id"], name: "index_meetup_wines_on_meetup_id_and_user_id_and_wine_id", unique: true
    t.index ["meetup_id"], name: "index_meetup_wines_on_meetup_id"
    t.index ["user_id"], name: "index_meetup_wines_on_user_id"
    t.index ["wine_id"], name: "index_meetup_wines_on_wine_id"
  end

  create_table "meetups", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "creator_id", null: false
    t.text "description"
    t.string "location"
    t.datetime "starts_at", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.integer "wine_club_id", null: false
    t.index ["creator_id"], name: "index_meetups_on_creator_id"
    t.index ["wine_club_id"], name: "index_meetups_on_wine_club_id"
  end

  create_table "memberships", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "role", default: "regular", null: false
    t.string "status", default: "invited", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.integer "wine_club_id", null: false
    t.index ["user_id"], name: "index_memberships_on_user_id"
    t.index ["wine_club_id", "user_id"], name: "index_memberships_on_wine_club_id_and_user_id", unique: true
    t.index ["wine_club_id"], name: "index_memberships_on_wine_club_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "tasting_notes", force: :cascade do |t|
    t.text "body"
    t.datetime "created_at", null: false
    t.integer "meetup_wine_id", null: false
    t.integer "score", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["meetup_wine_id", "user_id"], name: "index_tasting_notes_on_meetup_wine_id_and_user_id", unique: true
    t.index ["meetup_wine_id"], name: "index_tasting_notes_on_meetup_wine_id"
    t.index ["user_id"], name: "index_tasting_notes_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.boolean "admin", default: false, null: false
    t.datetime "created_at", null: false
    t.string "email_address"
    t.string "name"
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  create_table "wine_clubs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "invite_code"
    t.string "name", null: false
    t.datetime "updated_at", null: false
    t.index ["invite_code"], name: "index_wine_clubs_on_invite_code", unique: true
  end

  create_table "wines", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "grape"
    t.string "name", null: false
    t.string "region"
    t.datetime "updated_at", null: false
    t.integer "vintage"
  end

  add_foreign_key "attendances", "meetups"
  add_foreign_key "attendances", "users"
  add_foreign_key "cellar_entries", "users", column: "holder_id"
  add_foreign_key "cellar_entries", "wine_clubs"
  add_foreign_key "cellar_entries", "wines"
  add_foreign_key "meetup_hosts", "meetups"
  add_foreign_key "meetup_hosts", "users"
  add_foreign_key "meetup_wines", "meetups"
  add_foreign_key "meetup_wines", "users"
  add_foreign_key "meetup_wines", "wines"
  add_foreign_key "meetups", "users", column: "creator_id"
  add_foreign_key "meetups", "wine_clubs"
  add_foreign_key "memberships", "users"
  add_foreign_key "memberships", "wine_clubs"
  add_foreign_key "sessions", "users"
  add_foreign_key "tasting_notes", "meetup_wines"
  add_foreign_key "tasting_notes", "users"
end
