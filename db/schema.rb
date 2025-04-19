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

ActiveRecord::Schema[7.2].define(version: 2024_12_01_075303) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "customers", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_customers_on_name"
  end

  create_table "document_statuses", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_document_statuses_on_name"
  end

  create_table "document_types", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_document_types_on_name"
  end

  create_table "order_items", force: :cascade do |t|
    t.bigint "order_id", null: false
    t.bigint "product_id", null: false
    t.integer "qty", default: 0
    t.float "unit_price", default: 0.0
    t.float "price", default: 0.0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_order_items_on_order_id"
    t.index ["product_id"], name: "index_order_items_on_product_id"
  end

  create_table "orders", force: :cascade do |t|
    t.bigint "document_type_id", null: false
    t.string "doc_no"
    t.datetime "doc_date"
    t.integer "total_qty", default: 0
    t.float "total_price", default: 0.0
    t.bigint "customer_id", null: false
    t.bigint "warehouse_id", null: false
    t.bigint "document_status_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["customer_id"], name: "index_orders_on_customer_id"
    t.index ["doc_date"], name: "index_orders_on_doc_date"
    t.index ["doc_no"], name: "index_orders_on_doc_no"
    t.index ["document_status_id"], name: "index_orders_on_document_status_id"
    t.index ["document_type_id"], name: "index_orders_on_document_type_id"
    t.index ["warehouse_id"], name: "index_orders_on_warehouse_id"
  end

  create_table "products", force: :cascade do |t|
    t.string "name"
    t.float "unit_price", default: 0.0
    t.integer "total_qty", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_products_on_name"
  end

  create_table "purchase_items", force: :cascade do |t|
    t.bigint "purchase_id", null: false
    t.bigint "product_id", null: false
    t.integer "qty"
    t.float "unit_price"
    t.float "price"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_purchase_items_on_product_id"
    t.index ["purchase_id"], name: "index_purchase_items_on_purchase_id"
  end

  create_table "purchases", force: :cascade do |t|
    t.bigint "document_type_id", null: false
    t.string "doc_no"
    t.datetime "doc_date"
    t.integer "total_qty", default: 0
    t.float "total_price", default: 0.0
    t.bigint "supplier_id", null: false
    t.bigint "warehouse_id", null: false
    t.bigint "document_status_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["doc_date"], name: "index_purchases_on_doc_date"
    t.index ["doc_no"], name: "index_purchases_on_doc_no"
    t.index ["document_status_id"], name: "index_purchases_on_document_status_id"
    t.index ["document_type_id"], name: "index_purchases_on_document_type_id"
    t.index ["supplier_id"], name: "index_purchases_on_supplier_id"
    t.index ["warehouse_id"], name: "index_purchases_on_warehouse_id"
  end

  create_table "stocks", force: :cascade do |t|
    t.bigint "product_id", null: false
    t.bigint "warehouse_id", null: false
    t.integer "qty", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_stocks_on_product_id"
    t.index ["warehouse_id"], name: "index_stocks_on_warehouse_id"
  end

  create_table "suppliers", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_suppliers_on_name"
  end

  create_table "transaction_statuses", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_transaction_statuses_on_name"
  end

  create_table "transactions", force: :cascade do |t|
    t.datetime "transaction_date"
    t.bigint "product_id", null: false
    t.string "ref_no"
    t.bigint "document_type_id", null: false
    t.integer "begin_balance_qty", default: 0
    t.integer "balance_qty", default: 0
    t.integer "inc_qty", default: 0
    t.integer "dec_qty", default: 0
    t.bigint "transaction_status_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["document_type_id"], name: "index_transactions_on_document_type_id"
    t.index ["product_id"], name: "index_transactions_on_product_id"
    t.index ["ref_no"], name: "index_transactions_on_ref_no"
    t.index ["transaction_date"], name: "index_transactions_on_transaction_date"
    t.index ["transaction_status_id"], name: "index_transactions_on_transaction_status_id"
  end

  create_table "transfer_items", force: :cascade do |t|
    t.bigint "transfer_id", null: false
    t.bigint "product_id", null: false
    t.integer "qty", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_transfer_items_on_product_id"
    t.index ["transfer_id"], name: "index_transfer_items_on_transfer_id"
  end

  create_table "transfers", force: :cascade do |t|
    t.bigint "document_type_id", null: false
    t.string "doc_no"
    t.datetime "doc_date"
    t.integer "total_qty", default: 0
    t.bigint "document_status_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "form_warehouse_id"
    t.bigint "to_warehouse_id"
    t.index ["doc_date"], name: "index_transfers_on_doc_date"
    t.index ["doc_no"], name: "index_transfers_on_doc_no"
    t.index ["document_status_id"], name: "index_transfers_on_document_status_id"
    t.index ["document_type_id"], name: "index_transfers_on_document_type_id"
    t.index ["form_warehouse_id"], name: "index_transfers_on_form_warehouse_id"
    t.index ["to_warehouse_id"], name: "index_transfers_on_to_warehouse_id"
  end

  create_table "warehouses", force: :cascade do |t|
    t.string "name"
    t.integer "total_qty", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_warehouses_on_name"
  end

  create_table "waste_items", force: :cascade do |t|
    t.bigint "waste_id", null: false
    t.bigint "product_id", null: false
    t.integer "qty", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["product_id"], name: "index_waste_items_on_product_id"
    t.index ["waste_id"], name: "index_waste_items_on_waste_id"
  end

  create_table "wastes", force: :cascade do |t|
    t.bigint "document_type_id", null: false
    t.string "doc_no"
    t.datetime "doc_dat"
    t.integer "total_qty", default: 0
    t.bigint "document_status_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "warehouse_id", null: false
    t.index ["doc_dat"], name: "index_wastes_on_doc_dat"
    t.index ["doc_no"], name: "index_wastes_on_doc_no"
    t.index ["document_status_id"], name: "index_wastes_on_document_status_id"
    t.index ["document_type_id"], name: "index_wastes_on_document_type_id"
    t.index ["warehouse_id"], name: "index_wastes_on_warehouse_id"
  end

  add_foreign_key "order_items", "orders"
  add_foreign_key "order_items", "products"
  add_foreign_key "orders", "customers", on_delete: :restrict
  add_foreign_key "orders", "document_statuses", on_delete: :restrict
  add_foreign_key "orders", "document_types", on_delete: :restrict
  add_foreign_key "orders", "warehouses", on_delete: :restrict
  add_foreign_key "purchase_items", "products"
  add_foreign_key "purchase_items", "purchases"
  add_foreign_key "purchases", "document_statuses"
  add_foreign_key "purchases", "document_types"
  add_foreign_key "purchases", "suppliers"
  add_foreign_key "purchases", "warehouses"
  add_foreign_key "stocks", "products", on_delete: :restrict
  add_foreign_key "stocks", "warehouses", on_delete: :restrict
  add_foreign_key "transactions", "document_types", on_delete: :restrict
  add_foreign_key "transactions", "products", on_delete: :restrict
  add_foreign_key "transactions", "transaction_statuses", on_delete: :restrict
  add_foreign_key "transfer_items", "products"
  add_foreign_key "transfer_items", "transfers"
  add_foreign_key "transfers", "document_statuses"
  add_foreign_key "transfers", "document_types"
  add_foreign_key "transfers", "warehouses", column: "form_warehouse_id"
  add_foreign_key "transfers", "warehouses", column: "to_warehouse_id"
  add_foreign_key "waste_items", "products"
  add_foreign_key "waste_items", "wastes"
  add_foreign_key "wastes", "document_statuses"
  add_foreign_key "wastes", "document_types"
  add_foreign_key "wastes", "warehouses", on_delete: :restrict
end
