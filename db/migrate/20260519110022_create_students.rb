class CreateStudents < ActiveRecord::Migration[7.2]
  def change
    create_table :students do |t|
      t.references :school, null: false, foreign_key: true
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :email, null: false
      t.string :phone, null: false
      t.string :guardian_name

      t.timestamps
    end

    add_index :students, [ :school_id, :email ], unique: true
    add_index :students, [ :school_id, :last_name, :first_name ]
  end
end
