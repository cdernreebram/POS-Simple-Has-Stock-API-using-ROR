class AddFormWarehouseAndToWarehouseToTransfers < ActiveRecord::Migration[7.2]
  def change
    add_reference :transfers, :form_warehouse, foreign_key: { to_table: :warehouses }
    add_reference :transfers, :to_warehouse, foreign_key: { to_table: :warehouses }
  end
end
