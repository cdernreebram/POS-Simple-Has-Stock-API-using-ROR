class CreatePurchaseItems < ActiveRecord::Migration[7.2]
  def change
    create_table :purchase_items do |t|
      t.references :purchase, null: false, foreign_key: {on_detele: :cascade}
      t.references :product, null: false, foreign_key: {on_detele: :restrict}
      t.integer :qty
      t.float :unit_price
      t.float :price

      t.timestamps
    end
  end
end
