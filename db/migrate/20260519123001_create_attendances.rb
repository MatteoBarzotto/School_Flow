class CreateAttendances < ActiveRecord::Migration[7.2]
  def change
    create_table :attendances do |t|
      t.references :lesson_session, null: false, foreign_key: true
      t.references :enrollment, null: false, foreign_key: true
      t.integer :status, null: false, default: 0
      t.text :note

      t.timestamps
    end

    add_index :attendances, [ :lesson_session_id, :enrollment_id ], unique: true
    add_index :attendances, :status
  end
end
