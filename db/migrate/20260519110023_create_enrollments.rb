class CreateEnrollments < ActiveRecord::Migration[7.2]
  def change
    create_table :enrollments do |t|
      t.references :course, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: true
      t.integer :status, null: false, default: 0
      t.date :enrolled_on, null: false
      t.text :notes

      t.timestamps
    end

    add_index :enrollments, [ :course_id, :student_id ], unique: true
    add_index :enrollments, :status
  end
end
