class CreatePayments < ActiveRecord::Migration[7.2]
  def change
    create_table :payments do |t|
      t.references :enrollment, null: false, foreign_key: true
      t.integer :amount_cents, null: false
      t.date :due_on, null: false
      t.date :paid_on
      t.integer :status, null: false, default: 0
      t.string :payment_method

      t.timestamps
    end

    add_index :payments, [ :status, :due_on ]
  end
end
