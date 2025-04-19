class CreateTransfers < ActiveRecord::Migration[7.2]
  def change
    create_table :transfers do |t|
      t.references :document_type, null: false, foreign_key: {on_detele: :restrict}
      t.string :doc_no, index: true
      t.datetime :doc_date, index: true
      t.integer :total_qty, default: 0
      t.references :document_status, null: false, foreign_key: {on_detele: :restrict}

      t.timestamps
    end
  end
end
