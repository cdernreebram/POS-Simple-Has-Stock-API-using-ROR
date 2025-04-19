class Stock < ApplicationRecord
  belongs_to :product
  belongs_to :warehouse

  validates :qty, presence: true

  after_save :update_total_qty_in_warehouse_and_product
  after_destroy :update_total_qty_in_warehouse_and_product

  def update_total_qty_in_warehouse_and_product
    warehouse.update(total_qty: warehouse.stocks.sum(:qty))
    product.update(total_qty: product.stocks.sum(:qty))
  end


end
