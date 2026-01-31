class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.references :user, null: false, foreign_key: true
      t.references :product, null: false, foreign_key: true
      t.integer :rating, null: false
      t.text :content
      t.boolean :verified_purchase, default: false

      t.timestamps
    end

    add_index :reviews, [:product_id, :rating]
  end
end
