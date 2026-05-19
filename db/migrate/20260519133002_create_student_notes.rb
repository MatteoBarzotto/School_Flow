class CreateStudentNotes < ActiveRecord::Migration[7.2]
  def change
    create_table :student_notes do |t|
      t.references :student, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :category, null: false, default: 0
      t.text :body, null: false
      t.date :follow_up_on

      t.timestamps
    end

    add_index :student_notes, [ :student_id, :created_at ]
    add_index :student_notes, :follow_up_on
  end
end
