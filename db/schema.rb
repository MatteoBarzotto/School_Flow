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

ActiveRecord::Schema[7.2].define(version: 2026_05_19_133002) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "attendances", force: :cascade do |t|
    t.bigint "lesson_session_id", null: false
    t.bigint "enrollment_id", null: false
    t.integer "status", default: 0, null: false
    t.text "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["enrollment_id"], name: "index_attendances_on_enrollment_id"
    t.index ["lesson_session_id", "enrollment_id"], name: "index_attendances_on_lesson_session_id_and_enrollment_id", unique: true
    t.index ["lesson_session_id"], name: "index_attendances_on_lesson_session_id"
    t.index ["status"], name: "index_attendances_on_status"
  end

  create_table "courses", force: :cascade do |t|
    t.bigint "school_id", null: false
    t.bigint "instructor_id", null: false
    t.string "title", null: false
    t.string "category", null: false
    t.string "level", null: false
    t.date "starts_on", null: false
    t.date "ends_on", null: false
    t.integer "capacity", default: 12, null: false
    t.integer "price_cents", default: 0, null: false
    t.integer "status", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["instructor_id"], name: "index_courses_on_instructor_id"
    t.index ["school_id", "status"], name: "index_courses_on_school_id_and_status"
    t.index ["school_id"], name: "index_courses_on_school_id"
    t.index ["starts_on"], name: "index_courses_on_starts_on"
  end

  create_table "enrollments", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.bigint "student_id", null: false
    t.integer "status", default: 0, null: false
    t.date "enrolled_on", null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id", "student_id"], name: "index_enrollments_on_course_id_and_student_id", unique: true
    t.index ["course_id"], name: "index_enrollments_on_course_id"
    t.index ["status"], name: "index_enrollments_on_status"
    t.index ["student_id"], name: "index_enrollments_on_student_id"
  end

  create_table "instructors", force: :cascade do |t|
    t.bigint "school_id", null: false
    t.string "name", null: false
    t.string "email", null: false
    t.string "specialty", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["school_id", "email"], name: "index_instructors_on_school_id_and_email", unique: true
    t.index ["school_id"], name: "index_instructors_on_school_id"
  end

  create_table "lesson_sessions", force: :cascade do |t|
    t.bigint "course_id", null: false
    t.datetime "starts_at", null: false
    t.integer "duration_minutes", default: 60, null: false
    t.string "topic", null: false
    t.integer "status", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id", "starts_at"], name: "index_lesson_sessions_on_course_id_and_starts_at", unique: true
    t.index ["course_id"], name: "index_lesson_sessions_on_course_id"
    t.index ["starts_at"], name: "index_lesson_sessions_on_starts_at"
  end

  create_table "notifications", force: :cascade do |t|
    t.bigint "school_id", null: false
    t.string "title", null: false
    t.text "body", null: false
    t.integer "category", default: 0, null: false
    t.integer "priority", default: 0, null: false
    t.datetime "read_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["school_id", "category"], name: "index_notifications_on_school_id_and_category"
    t.index ["school_id", "read_at"], name: "index_notifications_on_school_id_and_read_at"
    t.index ["school_id"], name: "index_notifications_on_school_id"
  end

  create_table "payments", force: :cascade do |t|
    t.bigint "enrollment_id", null: false
    t.integer "amount_cents", null: false
    t.date "due_on", null: false
    t.date "paid_on"
    t.integer "status", default: 0, null: false
    t.string "payment_method"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["enrollment_id"], name: "index_payments_on_enrollment_id"
    t.index ["status", "due_on"], name: "index_payments_on_status_and_due_on"
  end

  create_table "schools", force: :cascade do |t|
    t.string "name", null: false
    t.string "slug", null: false
    t.string "contact_email", null: false
    t.integer "subscription_plan", default: 0, null: false
    t.integer "status", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["contact_email"], name: "index_schools_on_contact_email", unique: true
    t.index ["slug"], name: "index_schools_on_slug", unique: true
  end

  create_table "student_notes", force: :cascade do |t|
    t.bigint "student_id", null: false
    t.bigint "user_id", null: false
    t.integer "category", default: 0, null: false
    t.text "body", null: false
    t.date "follow_up_on"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["follow_up_on"], name: "index_student_notes_on_follow_up_on"
    t.index ["student_id", "created_at"], name: "index_student_notes_on_student_id_and_created_at"
    t.index ["student_id"], name: "index_student_notes_on_student_id"
    t.index ["user_id"], name: "index_student_notes_on_user_id"
  end

  create_table "students", force: :cascade do |t|
    t.bigint "school_id", null: false
    t.string "first_name", null: false
    t.string "last_name", null: false
    t.string "email", null: false
    t.string "phone", null: false
    t.string "guardian_name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["school_id", "email"], name: "index_students_on_school_id_and_email", unique: true
    t.index ["school_id", "last_name", "first_name"], name: "index_students_on_school_id_and_last_name_and_first_name"
    t.index ["school_id"], name: "index_students_on_school_id"
  end

  create_table "users", force: :cascade do |t|
    t.bigint "school_id", null: false
    t.bigint "instructor_id"
    t.string "name", null: false
    t.string "email", null: false
    t.integer "role", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["instructor_id"], name: "index_users_on_instructor_id"
    t.index ["role"], name: "index_users_on_role"
    t.index ["school_id", "email"], name: "index_users_on_school_id_and_email", unique: true
    t.index ["school_id"], name: "index_users_on_school_id"
  end

  add_foreign_key "attendances", "enrollments"
  add_foreign_key "attendances", "lesson_sessions"
  add_foreign_key "courses", "instructors"
  add_foreign_key "courses", "schools"
  add_foreign_key "enrollments", "courses"
  add_foreign_key "enrollments", "students"
  add_foreign_key "instructors", "schools"
  add_foreign_key "lesson_sessions", "courses"
  add_foreign_key "notifications", "schools"
  add_foreign_key "payments", "enrollments"
  add_foreign_key "student_notes", "students"
  add_foreign_key "student_notes", "users"
  add_foreign_key "students", "schools"
  add_foreign_key "users", "instructors"
  add_foreign_key "users", "schools"
end
