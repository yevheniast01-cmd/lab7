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

ActiveRecord::Schema[8.1].define(version: 2026_11_23_124415) do
  create_table "classrooms", force: :cascade do |t|
    t.string "number"
    t.string "building"
    t.integer "capacity"
    t.string "room_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "lessons", force: :cascade do |t|
    t.integer "study_group_id", null: false
    t.integer "teacher_id", null: false
    t.integer "subject_id", null: false
    t.integer "classroom_id", null: false
    t.integer "time_slot_id", null: false
    t.integer "day_of_week"
    t.string "week_type"
    t.string "lesson_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["classroom_id"], name: "index_lessons_on_classroom_id"
    t.index ["study_group_id"], name: "index_lessons_on_study_group_id"
    t.index ["subject_id"], name: "index_lessons_on_subject_id"
    t.index ["teacher_id"], name: "index_lessons_on_teacher_id"
    t.index ["time_slot_id"], name: "index_lessons_on_time_slot_id"
  end

  create_table "study_groups", force: :cascade do |t|
    t.string "name"
    t.integer "course"
    t.string "speciality"
    t.integer "students_count"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "curator_id"
    t.index ["curator_id"], name: "index_study_groups_on_curator_id", unique: true
  end

  create_table "subjects", force: :cascade do |t|
    t.string "name"
    t.integer "hours"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "subjects_teachers", id: false, force: :cascade do |t|
    t.integer "subject_id", null: false
    t.integer "teacher_id", null: false
    t.index ["subject_id", "teacher_id"], name: "index_subjects_teachers_on_subject_id_and_teacher_id", unique: true
  end

  create_table "teachers", force: :cascade do |t|
    t.string "full_name"
    t.string "position"
    t.string "department"
    t.string "email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "time_slots", force: :cascade do |t|
    t.integer "number"
    t.time "starts_at"
    t.time "ends_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "full_name", default: "", null: false
    t.integer "role", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "lessons", "classrooms"
  add_foreign_key "lessons", "study_groups"
  add_foreign_key "lessons", "subjects"
  add_foreign_key "lessons", "teachers"
  add_foreign_key "lessons", "time_slots"
  add_foreign_key "study_groups", "teachers", column: "curator_id"
end
