class CreateInstructors < ActiveRecord::Migration[7.2]
  def change
    create_table :instructors do |t|
      t.references :school, null: false, foreign_key: true
      t.string :name, null: false
      t.string :email, null: false
      t.string :specialty, null: false

      t.timestamps
    end

    add_index :instructors, [ :school_id, :email ], unique: true
  end
end
