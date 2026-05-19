class CreateLessonSessions < ActiveRecord::Migration[7.2]
  def change
    create_table :lesson_sessions do |t|
      t.references :course, null: false, foreign_key: true
      t.datetime :starts_at, null: false
      t.integer :duration_minutes, null: false, default: 60
      t.string :topic, null: false
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :lesson_sessions, [ :course_id, :starts_at ], unique: true
    add_index :lesson_sessions, :starts_at
  end
end
