class CreateNotifications < ActiveRecord::Migration[7.2]
  def change
    create_table :notifications do |t|
      t.references :school, null: false, foreign_key: true
      t.string :title, null: false
      t.text :body, null: false
      t.integer :category, null: false, default: 0
      t.integer :priority, null: false, default: 0
      t.datetime :read_at

      t.timestamps
    end

    add_index :notifications, [ :school_id, :read_at ]
    add_index :notifications, [ :school_id, :category ]
  end
end
