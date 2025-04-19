class TransferItem < ApplicationRecord
  belongs_to :transfer
  belongs_to :product

  after_save :update_transfer_item

  def update_transfer_item
    transfer.update(total_qty: transfer.transfer_items.sum(:qty))
  end
end
