class Warehouse < ApplicationRecord
  has_many :outgoing_transfers, class_name: 'Transfer', foreign_key: 'form_warehouse_id'
  has_many :incoming_transfers, class_name: 'Transfer', foreign_key: 'to_warehouse_id'
  has_many :stocks
end
