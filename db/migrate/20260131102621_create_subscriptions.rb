class CreateSubscriptions < ActiveRecord::Migration[8.1]
  def change
    create_table :subscriptions do |t|
      t.references :user, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :interval, null: false
      t.date :next_billing_date, null: false
      t.boolean :active, default: true
      t.string :billing_key

      t.timestamps
    end

    add_index :subscriptions, [:user_id, :active]
    add_index :subscriptions, [:active, :next_billing_date]
  end
end
