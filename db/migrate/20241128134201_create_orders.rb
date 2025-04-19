class CreateOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :orders do |t|
      t.references :document_type, null: false, foreign_key: {on_delete: :restrict}
      t.string :doc_no, index: true
      t.datetime :doc_date, index: true
      t.integer :total_qty, default: 0
      t.float :total_price, default: 0
      t.references :customer, null: false, foreign_key: {on_delete: :restrict}
      t.references :warehouse, null: false, foreign_key: {on_delete: :restrict}
      t.references :document_status, null: false, foreign_key: {on_delete: :restrict}

      t.timestamps
    end
  end
end
