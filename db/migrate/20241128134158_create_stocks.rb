class CreateStocks < ActiveRecord::Migration[7.2]
  def change
    create_table :stocks do |t|
      t.references :product, null: false, foreign_key: {on_delete: :restrict}
      t.references :warehouse, null: false, foreign_key: {on_delete: :restrict}
      t.integer :qty, default: 0

      t.timestamps
    end
  end
end
