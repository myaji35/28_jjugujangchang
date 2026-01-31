class CreateStores < ActiveRecord::Migration[8.1]
  def change
    create_table :stores do |t|
      t.string :name, null: false
      t.text :address, null: false
      t.decimal :latitude, precision: 10, scale: 6
      t.decimal :longitude, precision: 10, scale: 6
      t.string :phone
      t.text :menu_info
      t.decimal :rating, precision: 3, scale: 2, default: 0.0
      t.integer :review_count, default: 0
      t.text :business_hours
      t.boolean :reservation_available, default: true

      t.timestamps
    end

    add_index :stores, [:latitude, :longitude]
  end
end
