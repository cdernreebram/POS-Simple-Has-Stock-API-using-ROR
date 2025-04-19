class CreateTransferItems < ActiveRecord::Migration[7.2]
  def change
    create_table :transfer_items do |t|
      t.references :transfer, null: false, foreign_key: {on_detele: :cascade}
      t.references :product, null: false, foreign_key: {on_detele: :restrict}
      t.integer :qty, default: 0

      t.timestamps
    end
  end
end
