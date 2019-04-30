# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 2019_04_28_075652) do

  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "admins", force: :cascade do |t|
    t.string "fName"
    t.string "lName"
    t.string "email"
    t.string "password"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "courses", force: :cascade do |t|
    t.string "class_name"
    t.integer "course_num"
    t.string "term"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "qualified_students", force: :cascade do |t|
    t.bigint "user_id"
    t.bigint "course_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_qualified_students_on_course_id"
    t.index ["user_id"], name: "index_qualified_students_on_user_id"
  end

  create_table "sections", force: :cascade do |t|
    t.integer "section_num"
    t.integer "student_id"
    t.integer "professor_id"
    t.bigint "course_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.time "start_time"
    t.time "end_time"
    t.string "days"
    t.index ["course_id"], name: "index_sections_on_course_id"
  end

  create_table "student_applications", force: :cascade do |t|
    t.string "phone"
    t.string "interested"
    t.bigint "user_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "status", default: "PENDING"
    t.index ["user_id"], name: "index_student_applications_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "role", default: "STUDENT", null: false
    t.string "first_name", default: "", null: false
    t.string "last_name", default: "", null: false
    t.string "buck_id"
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

  add_foreign_key "qualified_students", "courses"
  add_foreign_key "qualified_students", "users"
  add_foreign_key "sections", "courses"
  add_foreign_key "student_applications", "users"
end
