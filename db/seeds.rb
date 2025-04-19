DocumentStatus.find_or_create_by(name: "Finished")
DocumentStatus.find_or_create_by(name: "Canceled")

TransactionStatus.find_or_create_by(name: "Normal")
TransactionStatus.find_or_create_by(name: "Reverse")

DocumentType.find_or_create_by(name: "Purchase")
DocumentType.find_or_create_by(name: "Order")
DocumentType.find_or_create_by(name: "Transfer")
DocumentType.find_or_create_by(name: "Waste")

Customer.find_or_create_by(name: "Cus1")

Supplier.find_or_create_by(name: "Sup1")

Warehouse.find_or_create_by(name: "Wh1")
Warehouse.find_or_create_by(name: "Wh2")
Warehouse.find_or_create_by(name: "Wh3")
Warehouse.find_or_create_by(name: "Wh4")

Product.find_or_create_by(name: "P1",unit_price: 20)
Product.find_or_create_by(name: "P2",unit_price: 30)
Product.find_or_create_by(name: "P3",unit_price: 40)
Product.find_or_create_by(name: "P4",unit_price: 50)


