class CreateOrderItems < ActiveRecord::Migration[7.2]
  def change
    create_table :order_items do |t|
      t.references :order, null: false, foreign_key: {on_detele: :cascade}
      t.references :product, null: false, foreign_key: {on_detele: :restrict}
      t.integer :qty, default: 0
      t.float :unit_price, default: 0
      t.float :price, default: 0

      t.timestamps
    end
  end
end
