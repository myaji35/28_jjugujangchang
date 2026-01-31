# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_01_31_102633) do
  create_table "order_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "order_id", null: false
    t.integer "product_id", null: false
    t.integer "quantity", default: 1, null: false
    t.integer "unit_price", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_order_items_on_order_id"
    t.index ["product_id"], name: "index_order_items_on_product_id"
  end

  create_table "orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "delivered_at"
    t.string "payment_method"
    t.string "portone_transaction_id"
    t.datetime "shipped_at"
    t.integer "status", default: 0
    t.integer "total_price", null: false
    t.string "tracking_number"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["created_at"], name: "index_orders_on_created_at"
    t.index ["user_id", "status"], name: "index_orders_on_user_id_and_status"
    t.index ["user_id"], name: "index_orders_on_user_id"
  end

  create_table "products", force: :cascade do |t|
    t.boolean "available", default: true
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.integer "price", null: false
    t.string "slug", null: false
    t.string "spicy_level"
    t.integer "stock_quantity", default: 0
    t.datetime "updated_at", null: false
    t.integer "weight", default: 300
    t.index ["slug"], name: "index_products_on_slug", unique: true
  end

  create_table "reservations", force: :cascade do |t|
    t.datetime "cancelled_at"
    t.datetime "confirmed_at"
    t.datetime "created_at", null: false
    t.integer "party_size", null: false
    t.datetime "reserved_at", null: false
    t.text "special_request"
    t.integer "status", default: 0
    t.integer "store_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["store_id", "reserved_at"], name: "index_reservations_on_store_id_and_reserved_at"
    t.index ["store_id"], name: "index_reservations_on_store_id"
    t.index ["user_id", "status"], name: "index_reservations_on_user_id_and_status"
    t.index ["user_id"], name: "index_reservations_on_user_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.text "content"
    t.datetime "created_at", null: false
    t.integer "product_id", null: false
    t.integer "rating", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.boolean "verified_purchase", default: false
    t.index ["product_id", "rating"], name: "index_reviews_on_product_id_and_rating"
    t.index ["product_id"], name: "index_reviews_on_product_id"
    t.index ["user_id"], name: "index_reviews_on_user_id"
  end

  create_table "stores", force: :cascade do |t|
    t.text "address", null: false
    t.text "business_hours"
    t.datetime "created_at", null: false
    t.decimal "latitude", precision: 10, scale: 6
    t.decimal "longitude", precision: 10, scale: 6
    t.text "menu_info"
    t.string "name", null: false
    t.string "phone"
    t.decimal "rating", precision: 3, scale: 2, default: "0.0"
    t.boolean "reservation_available", default: true
    t.integer "review_count", default: 0
    t.datetime "updated_at", null: false
    t.index ["latitude", "longitude"], name: "index_stores_on_latitude_and_longitude"
  end

  create_table "subscriptions", force: :cascade do |t|
    t.boolean "active", default: true
    t.string "billing_key"
    t.datetime "created_at", null: false
    t.integer "interval", null: false
    t.date "next_billing_date", null: false
    t.integer "product_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["active", "next_billing_date"], name: "index_subscriptions_on_active_and_next_billing_date"
    t.index ["product_id"], name: "index_subscriptions_on_product_id"
    t.index ["user_id", "active"], name: "index_subscriptions_on_user_id_and_active"
    t.index ["user_id"], name: "index_subscriptions_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.text "address"
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "name", null: false
    t.string "password_digest", null: false
    t.string "phone"
    t.integer "point", default: 0
    t.integer "status", default: 0
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "order_items", "orders"
  add_foreign_key "order_items", "products"
  add_foreign_key "orders", "users"
  add_foreign_key "reservations", "stores"
  add_foreign_key "reservations", "users"
  add_foreign_key "reviews", "products"
  add_foreign_key "reviews", "users"
  add_foreign_key "subscriptions", "products"
  add_foreign_key "subscriptions", "users"
end
