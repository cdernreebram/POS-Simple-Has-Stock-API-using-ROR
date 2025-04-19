class Waste < ApplicationRecord
  has_many :waste_items
  accepts_nested_attributes_for :waste_items

  before_create :set_up_waste_document,:update_finished_status
  after_create :create_transaction
  after_update :update_transaction_status

  validate :update_canceled_status, on: :update

  def set_up_waste_document
    date_part = Time.now.strftime("%y%m%d")
    number_part = (Waste.count + 1).to_s.rjust(4, "0")

    self.doc_no = "Waste-#{date_part}-#{number_part}"
    self.doc_dat = Time.now
    self.document_type_id = DocumentType::Waste_ID
  end

  def update_finished_status
    self.document_status_id = DocumentStatus::Finished_ID

    if waste_items.present?
      waste_items.each do |waste_item|
        product = waste_item.product
        stock_out = Stock.find_by(product: product, warehouse: self.warehouse_id)
        if stock_out.nil?
          errors.add(:stock_out, "Stock not found")
          return
        end
        stock_out.qty -= waste_item.qty
        stock_out.save
      end
    end

  end

  def update_canceled_status
    if self.document_status_id != DocumentStatus::Canceled_ID
      errors.add(:document_status_id, "Order is canceled")
      return
    end
    self.document_status_id = DocumentStatus::Canceled_ID

    if waste_items.present?
      waste_items.each do |waste_item|
        product = waste_item.product
        stock_entry = Stock.find_by(product: product, warehouse: self.warehouse_id)
        if stock_entry.nil?
          errors.add(:stock_entry, "Stock not found")
          return
        end
        stock_entry.qty += waste_item.qty
        stock_entry.save
      end
    end
  end

  def create_transaction
    waste_items.each do |waste_item|
      product = waste_item.product
      stock_out = Stock.find_by(product: product, warehouse: self.warehouse_id)
      if stock_out.nil?
        errors.add(:stock_out, "Stock not found")
        return
      end
      Transaction.create(
        transaction_date: self.doc_dat,
        product_id: waste_item.product_id,
        ref_no: self.doc_no,
        document_type_id: DocumentType::Waste_ID,
        begin_balance_qty: stock_out.qty,
        balance_qty: stock_out.qty - waste_item.qty,
        inc_qty: self.document_status_id == DocumentStatus::Canceled_ID ? waste_item.qty : 0,
        dec_qty: self.document_status_id == DocumentStatus::Finished_ID ? waste_item.qty : 0,
        transaction_status_id: self.document_status_id == DocumentStatus::Finished_ID ? TransactionStatus::Normal_ID : TransactionStatus::Reverse_ID
      )
    end
  end

  def update_transaction_status
    waste_items.each do |waste_item|
      transactions = Transaction.where(
        ref_no: self.doc_no,
        product_id: waste_item.product_id
      )
      transactions.each do |transaction|
        transaction.update(
          balance_qty: stock_out.qty + waste_item.qty,
          transaction_status_id: self.document_status_id == DocumentStatus::Finished_ID ? TransactionStatus::Normal_ID : TransactionStatus::Reverse_ID,
          inc_qty: self.document_status_id == DocumentStatus::Canceled_ID ? waste_item.qty : 0,
          dec_qty: self.document_status_id == DocumentStatus::Finished_ID ? waste_item.qty : 0
        )
      end
    end
  end

end
