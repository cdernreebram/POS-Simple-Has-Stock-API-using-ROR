class AddWarehouseIdToWaste < ActiveRecord::Migration[7.2]
  def change
    add_reference :wastes, :warehouse, null: false, foreign_key: {on_delete: :restrict}
  end
end
