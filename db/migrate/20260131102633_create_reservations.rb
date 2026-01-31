class CreateReservations < ActiveRecord::Migration[8.1]
  def change
    create_table :reservations do |t|
      t.references :user, null: false, foreign_key: true
      t.references :store, null: false, foreign_key: true
      t.datetime :reserved_at, null: false
      t.integer :party_size, null: false
      t.integer :status, default: 0
      t.text :special_request
      t.datetime :confirmed_at
      t.datetime :cancelled_at

      t.timestamps
    end

    add_index :reservations, [:user_id, :status]
    add_index :reservations, [:store_id, :reserved_at]
  end
end
