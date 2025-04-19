Rails.application.routes.draw do
  resources :transactions
  resources :transfer_items
  resources :transfers
  resources :waste_items
  resources :wastes
  resources :purchase_items
  resources :purchases
  resources :order_items
  resources :orders
  resources :transaction_statuses
  resources :document_statuses
  resources :document_types
  resources :stocks
  resources :warehouses
  resources :products
  resources :suppliers
  resources :customers
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
end
