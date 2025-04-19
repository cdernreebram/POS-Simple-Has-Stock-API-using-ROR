class WasteItem < ApplicationRecord
  belongs_to :waste
  belongs_to :product

  after_save :update_waste_item
  
  def update_waste_item
    waste.update(total_qty: waste.waste_items.sum(:qty))
  end
end
