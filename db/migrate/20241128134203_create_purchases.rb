class CreatePurchases < ActiveRecord::Migration[7.2]
  def change
    create_table :purchases do |t|
      t.references :document_type, null: false, foreign_key: {on_detele: :restrict}
      t.string :doc_no, index: true
      t.datetime :doc_date, index: true
      t.integer :total_qty, default: 0
      t.float :total_price, default: 0
      t.references :supplier, null: false, foreign_key: {on_detele: :restrict}
      t.references :warehouse, null: false, foreign_key: {on_detele: :restrict}
      t.references :document_status, null: false, foreign_key: {on_detele: :restrict}

      t.timestamps
    end
  end
end
