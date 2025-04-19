class Purchase < ApplicationRecord
  belongs_to :supplier
  belongs_to :warehouse

  has_many :purchase_items

  accepts_nested_attributes_for :purchase_items

  before_create :set_up_purchase_document
  after_create :create_stock, :create_transaction
  after_update :update_transaction_status

  validate :update_canceled_status, on: :update
  # validate :create_transaction_update_status, on: :update

  def set_up_purchase_document
    date_part = Time.now.strftime("%y%m%d")
    number_part = (Purchase.count + 1).to_s.rjust(4, "0")

    self.doc_no = "Purchase-#{date_part}-#{number_part}"
    self.doc_date = Time.now
    # self.total_price = purchase_items.sum(:price)
    # self.total_qty = purchase_items.sum(:qty)
    self.document_type_id = DocumentType::Purchase_ID
    self.document_status_id = DocumentStatus::Finished_ID
  end

  def create_stock
    purchase_items.each do |purchase_item|
      warehouse_stock = Stock.find_by(product: purchase_item.product, warehouse: self.warehouse_id)
    
      if warehouse_stock.nil?
        Stock.create(
          product_id: purchase_item.product_id,
          warehouse_id: self.warehouse_id,
          qty: purchase_item.qty
        )
        else
          warehouse_stock.qty += purchase_item.qty
          warehouse_stock.save
      end
    end
  end

  def update_canceled_status
    if self.document_status_id != DocumentStatus::Canceled_ID
      errors.add(:document_status_id, "Purchase is canceled")
      return
    end
    self.document_status_id = DocumentStatus::Canceled_ID
    
    if purchase_items.present?
      purchase_items.each do |purchase_item|
        product = purchase_item.product
        stock_out = Stock.find_by(product: product, warehouse: self.warehouse_id)
        if stock_out.nil?
          errors.add(:stock_out, "Stock not found")
          return
        end
        stock_out.qty -= purchase_item.qty
        stock_out.save
      end
    end
  end

  def create_transaction
    purchase_items.each do |purchase_item|
      warehouse_stock = Stock.find_by(product: purchase_item.product, warehouse: self.warehouse_id)
      if warehouse_stock.nil?
        errors.add(:stock, "Stock not found for product #{purchase_item.product_id}")
        return
      end

      Transaction.create(
        transaction_date: self.doc_date,
        product_id: purchase_item.product_id,
        ref_no: self.doc_no,
        document_type_id: DocumentType::Purchase_ID,
        begin_balance_qty: warehouse_stock.qty,
        balance_qty: warehouse_stock.qty + purchase_item.qty,
        inc_qty: self.document_status_id == DocumentStatus::Finished_ID ? purchase_item.qty : 0,
        dec_qty: self.document_status_id == DocumentStatus::Canceled_ID ? purchase_item.qty : 0,
        transaction_status_id: self.document_status_id == DocumentStatus::Finished_ID ? TransactionStatus::Normal_ID : TransactionStatus::Reverse_ID
      )
    end
  end

  def update_transaction_status
    purchase_items.each do |purchase_item|
      transactions = Transaction.where(
        ref_no: self.doc_no,
        product_id: purchase_item.product_id
      )

      transactions.each do |transaction|
        transaction.update(
          # balance_qty: warehouse_stock.qty - purchase_item.qty,
          transaction_status_id: self.document_status_id == DocumentStatus::Finished_ID ? TransactionStatus::Normal_ID : TransactionStatus::Reverse_ID,
          inc_qty: self.document_status_id == DocumentStatus::Finished_ID ? purchase_item.qty : 0,
          dec_qty: self.document_status_id == DocumentStatus::Canceled_ID ? purchase_item.qty : 0
        )
      end
    end
  end

  # def create_transaction_update_status
  #   purchase_items.each do |purchase_item|
  #     warehouse_stock = Stock.find_by(product: purchase_item.product, warehouse: self.warehouse_id)
  #     if warehouse_stock.nil?
  #       errors.add(:stock, "Stock not found for product #{purchase_item.product_id}")
  #       return
  #     end

  #     Transaction.create(
  #       transaction_date: self.doc_date,
  #       product_id: purchase_item.product_id,
  #       ref_no: self.doc_no,
  #       document_type_id: DocumentType::Purchase_ID,
  #       begin_balance_qty: warehouse_stock.qty,
  #       balance_qty: warehouse_stock.qty - purchase_item.qty,
  #       inc_qty: self.document_status_id == DocumentStatus::Finished_ID ? purchase_item.qty : 0,
  #       dec_qty: self.document_status_id == DocumentStatus::Canceled_ID ? purchase_item.qty : 0,
  #       transaction_status_id: self.document_status_id == DocumentStatus::Canceled_ID ? TransactionStatus::Normal_ID : TransactionStatus::Reverse_ID
  #     )
  #   end
  # end

end
