class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :total_price, null: false
      t.integer :status, default: 0
      t.string :tracking_number
      t.datetime :shipped_at
      t.datetime :delivered_at
      t.string :payment_method
      t.string :portone_transaction_id

      t.timestamps
    end

    add_index :orders, [:user_id, :status]
    add_index :orders, :created_at
  end
end
