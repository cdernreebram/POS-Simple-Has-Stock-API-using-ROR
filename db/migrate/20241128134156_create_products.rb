class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :name, index: true
      t.float :unit_price, default: 0
      t.integer :total_qty, default: 0

      t.timestamps
    end
  end
end
