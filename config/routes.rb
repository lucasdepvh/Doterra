Rails.application.routes.draw do
  get 'stock/stock'
  resources :consultants
  devise_for :users
  resources :requests
  resources :products
  post 'add-catalog-product/:id', to: "products#update_add_catalog", as: "update_add_catalog"
  get 'catalog-list', to: "products#index_catalog", as: "index_catalog"
  get 'catalog-product-edit/:id', to: "products#edit_product_catalog", as: "edit_product_catalog"
  post 'catalog-product-edit-update/:id', to: "products#update_product_catalog", as: "update_product_catalog"
  delete 'delete-product-catalog/:id', to: 'products#catalog_destroy', as: 'delete_catalogo_product'
  resources :clients
  root to: "requests#new"

  post 'requests/put-payment/:id', to: "requests#billed_request", as: "payment_put"
  #usuarios
  get '/users', to: "users#index", as: "listing_user"
  post 'users/put-payment-user/:id', to: "users#payment_user", as: "payment_put_user"
  post 'users/put-payment-user-not/:id', to: "users#payment_user_not", as: "payment_put_user_not"
  
  post 'user/enable_use/:id', to: "users#enable_use", as: "enable_use_path"
  post 'user/disable_use/:id', to: "users#disable_use", as: "disable_use_path"

  delete 'users/:id', to: "users#destroy", as: "delete_user"
  get 'pendings', to: "users#pendings ", as: "pendings"
  get 'config', to: "users#config_use", as: "config"
  post 'passoword/update', to: "users#update_password", as: "update_password"

  post "/editar/:id", to: "users#enable_use", as: "user_update"
 

  get 'passoword/update', to: "users#edit_password", as: "get_password"
  get '/states_by_city', to: "users#states_by_city"
  get 'user/show/:id', to: "users#show", as: "show_user"
  get 'user/edit/:id', to: "users#edit", as: "edit_user"

  get 'users/new', to: "users#new", as: "new_users"

  post 'novo/usuario', to: "users#create_consultants", as: "create_consultants_user"

  post 'novo/usuario/admin', to: "users#create", as: "create_users"

  get 'change-payment-day/:id', to: "users#change_payment_day", as: "change_payment_day"
  get 'history', to: "users#history", as: "history"
  get '/history/:id', to: "users#history_by_user", as: "history_by_user"
  put 'change-payment-day', to: "users#update_payment_day", as: 'update_payment_day'
  get 'categories/:id/products', to: "categories#products", as: "category_products", defaults: {format: 'json'}
  get '/users/incoming', to: "users#index_user_incoming", as: "index_user_incoming"
  # end
  # pedidos
  get 'filter', to: 'requests#filter'
  get 'requests-by-clients/:id', to: 'requests#listing_by_clients', as: "listing_by_clients"
  get "billed/:id", to: "requests#billed", as: "billed"
  get 'requests', to: "requests#index", as: "index_requests"
  post '/search-billed', to: "requests#billed", as: "search_billed"
  # end
  # consultor
  get 'meus/consultores', to: "consultants#all", as: "all_consultants"
  # end
  # stock
  post '/insert/stock', to: "stock#stock"
  # end
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
