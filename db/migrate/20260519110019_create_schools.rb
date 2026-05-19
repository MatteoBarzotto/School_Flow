class CreateSchools < ActiveRecord::Migration[7.2]
  def change
    create_table :schools do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.string :contact_email, null: false
      t.integer :subscription_plan, null: false, default: 0
      t.integer :status, null: false, default: 0

      t.timestamps
    end

    add_index :schools, :slug, unique: true
    add_index :schools, :contact_email, unique: true
  end
end
