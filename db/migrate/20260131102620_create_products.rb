class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.integer :price, null: false
      t.integer :weight, default: 300
      t.integer :stock_quantity, default: 0
      t.string :spicy_level
      t.boolean :available, default: true

      t.timestamps
    end
    add_index :products, :slug, unique: true
  end
end
