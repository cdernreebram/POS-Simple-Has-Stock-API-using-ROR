class Transfer < ApplicationRecord
  belongs_to :from_warehouse, class_name: "Warehouse", foreign_key: "form_warehouse_id"
  belongs_to :to_warehouse, class_name: "Warehouse", foreign_key: "to_warehouse_id"

  has_many :transfer_items
  accepts_nested_attributes_for :transfer_items

  before_create :set_up_transfer_document,:update_finished_status
  after_create :create_transaction
  after_update :update_transaction_status

  validate :update_canceled_status, on: :update

  def set_up_transfer_document
    date_part = Time.now.strftime("%y%m%d")
    number_part = (Transfer.count + 1).to_s.rjust(4, "0")

    self.doc_no = "Transfer-#{date_part}-#{number_part}"
    self.doc_date = Time.now
    self.document_type_id = DocumentType::Transfer_ID
    self.document_status_id = DocumentStatus::Finished_ID
  end

  def update_finished_status
    self.document_status_id = DocumentStatus::Finished_ID

    if transfer_items.present?
      transfer_items.each do |transfer_item|
        product = transfer_item.product
        stock_entry = Stock.find_by(product: product, warehouse: self.from_warehouse)
        stock_out = Stock.find_by(product: product, warehouse: self.to_warehouse)
        if stock_entry.nil?
          errors.add(:stock_entry, "Stock not found")
          return
        end
        if stock_out.nil?
          errors.add(:stock_out, "Stock not found")
          return
        end

        stock_entry.qty -= transfer_item.qty
        stock_out.qty += transfer_item.qty
        stock_entry.save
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

    if transfer_items.present?
      transfer_items.each do |transfer_item|
        product = transfer_item.product
        stock_entry = Stock.find_by(product: product, warehouse: self.from_warehouse)
        stock_out = Stock.find_by(product: product, warehouse: self.to_warehouse)
        if stock_entry.nil?
          errors.add(:stock_entry, "Stock not found")
          return
        end
        if stock_out.nil?
          errors.add(:stock_out, "Stock not found")
          return
        end
        stock_entry.qty += transfer_item.qty
        stock_out.qty -= transfer_item.qty
        stock_entry.save
        stock_out.save
      end
    end
  end

  def create_transaction
    transfer_items.each do |transfer_item|
      product = transfer_item.product
      stock_entry = Stock.find_by(product: product, warehouse: self.from_warehouse)
      stock_out = Stock.find_by(product: product, warehouse: self.to_warehouse)
      if stock_entry.nil?
        errors.add(:stock_entry, "Stock not found for from_warehouse")
        return
      end
      if stock_out.nil?
        errors.add(:stock_out, "Stock not found for to_warehouse")
        return
      end

  
      Transaction.create(
        transaction_date: self.doc_date,
        product_id: transfer_item.product_id,
        ref_no: self.doc_no,
        document_type_id: DocumentType::Transfer_ID,
        begin_balance_qty: stock_entry.qty, 
        balance_qty: stock_entry.qty - transfer_item.qty,                          
        dec_qty: transfer_item.qty,                            
        inc_qty: 0,                                        
        transaction_status_id: self.document_status_id == DocumentStatus::Finished_ID ? TransactionStatus::Normal_ID : TransactionStatus::Reverse_ID
      )

      Transaction.create(
        transaction_date: self.doc_date,
        product_id: transfer_item.product_id,
        ref_no: self.doc_no,
        document_type_id: DocumentType::Transfer_ID,
        begin_balance_qty: stock_out.qty,
        balance_qty: stock_out.qty + transfer_item.qty,                           
        dec_qty: 0,                                           
        inc_qty: transfer_item.qty,                           
        transaction_status_id: self.document_status_id == DocumentStatus::Finished_ID ? TransactionStatus::Normal_ID : TransactionStatus::Reverse_ID
      )
    end
  end

  def update_transaction_status
    transfer_items.each do |transfer_item|
      transactions = Transaction.where(ref_no: self.doc_no, product_id: transfer_item.product_id)
  
      transactions.each do |transaction|
        if transaction.dec_qty > 0
          transaction.update(
            balance_qty: transaction.balance_qty + transaction.inc_qty,
            transaction_status_id: TransactionStatus::Normal_ID,  
            inc_qty: transfer_item.qty, 
            dec_qty: 0                  
          )
        else
          transaction.update(
            balance_qty: transaction.balance_qty - transaction.dec_qty,
            transaction_status_id: TransactionStatus::Reverse_ID,  
            inc_qty: 0,                                             
            dec_qty: transfer_item.qty                               
          )
        end
      end
    end
  end
  
  
end
