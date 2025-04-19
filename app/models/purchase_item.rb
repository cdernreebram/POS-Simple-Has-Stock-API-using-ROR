class PurchaseItem < ApplicationRecord
  belongs_to :purchase
  belongs_to :product

  before_create :set_up_purchase_item
  after_save :update_related_purchase

  def set_up_purchase_item
    self.unit_price = product.unit_price
    self.price = unit_price * qty
  end

  def update_related_purchase
    purchase.update(total_qty: purchase.purchase_items.sum(:qty), total_price: purchase.purchase_items.sum(:price))
  end
end
