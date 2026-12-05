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

ActiveRecord::Schema[8.1].define(version: 2026_12_05_200000) do
  create_table "assignments", force: :cascade do |t|
    t.integer "subject_id", null: false
    t.string "title", null: false
    t.date "due_on", null: false
    t.text "notes"
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["completed_at", "due_on"], name: "index_assignments_on_completed_at_and_due_on"
    t.index ["subject_id"], name: "index_assignments_on_subject_id"
  end

  create_table "study_sessions", force: :cascade do |t|
    t.integer "subject_id", null: false
    t.date "studied_on", null: false
    t.integer "minutes", null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["studied_on"], name: "index_study_sessions_on_studied_on"
    t.index ["subject_id"], name: "index_study_sessions_on_subject_id"
  end

  create_table "subjects", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_subjects_on_name", unique: true
  end

  add_foreign_key "assignments", "subjects"
  add_foreign_key "study_sessions", "subjects"
end
