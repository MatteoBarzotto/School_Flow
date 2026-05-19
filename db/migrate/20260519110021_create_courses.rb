class CreateCourses < ActiveRecord::Migration[7.2]
  def change
    create_table :courses do |t|
      t.references :school, null: false, foreign_key: true
      t.references :instructor, null: false, foreign_key: true
      t.string :title, null: false
      t.string :category, null: false
      t.string :level, null: false
      t.date :starts_on, null: false
      t.date :ends_on, null: false
      t.integer :capacity, null: false, default: 12
      t.integer :price_cents, null: false, default: 0
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :courses, [ :school_id, :status ]
    add_index :courses, :starts_on
  end
end
