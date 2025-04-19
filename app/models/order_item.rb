class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  before_create :set_up_order_item

  after_save :update_related_order

  def set_up_order_item
    self.unit_price = product.unit_price
    self.price = unit_price * qty
  end

  def update_related_order
    order.update(total_qty: order.order_items.sum(:qty), total_price: order.order_items.sum(:price))
  end
end
