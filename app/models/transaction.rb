class Transaction < ApplicationRecord
  belongs_to :product
  # belongs_to :document_type
  belongs_to :transaction_status

end
