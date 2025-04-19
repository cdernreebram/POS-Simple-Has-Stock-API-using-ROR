class CreateTransactions < ActiveRecord::Migration[7.2]
  def change
    create_table :transactions do |t|
      t.datetime :transaction_date, index: true
      t.references :product, null: false, foreign_key: {on_delete: :restrict}
      t.string :ref_no, index: true
      t.references :document_type, null: false, foreign_key: {on_delete: :restrict}
      t.integer :begin_balance_qty, default: 0
      t.integer :balance_qty, default: 0
      t.integer :inc_qty, default: 0
      t.integer :dec_qty, default: 0
      t.references :transaction_status, null: false, foreign_key: {on_delete: :restrict}

      t.timestamps
    end
  end
end
