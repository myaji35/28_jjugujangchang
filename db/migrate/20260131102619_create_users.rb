class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :name, null: false
      t.string :phone
      t.text :address
      t.integer :status, default: 0
      t.integer :point, default: 0

      t.timestamps
    end

    add_index :users, :email, unique: true
  end
end
