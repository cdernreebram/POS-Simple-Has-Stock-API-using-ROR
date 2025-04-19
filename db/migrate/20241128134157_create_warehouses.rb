class CreateWarehouses < ActiveRecord::Migration[7.2]
  def change
    create_table :warehouses do |t|
      t.string :name, index: true
      t.integer :total_qty, default: 0

      t.timestamps
    end
  end
end
