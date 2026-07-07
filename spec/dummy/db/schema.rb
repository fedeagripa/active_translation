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

ActiveRecord::Schema[8.0].define(version: 2026_03_30_234626) do
  create_table "active_translate_entries", force: :cascade do |t|
    t.string "key", null: false
    t.string "locale", null: false
    t.text "original_text", null: false
    t.text "translated_text"
    t.string "context_path"
    t.boolean "verified", default: false
    t.boolean "ignored", default: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index [ "ignored" ], name: "index_active_translate_entries_on_ignored"
    t.index [ "key", "locale" ], name: "index_active_translate_entries_on_key_and_locale", unique: true
  end
end
