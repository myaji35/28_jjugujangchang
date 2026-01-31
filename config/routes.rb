Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Root
  root "pages#home"

  # Authentication
  get "signup", to: "registrations#new"
  post "signup", to: "registrations#create"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  # User profile
  resource :profile, only: [:show, :edit, :update]

  # Products
  resources :products, only: [:index, :show] do
    resources :reviews, only: [:create]
  end

  # Shopping cart
  resource :cart, only: [:show] do
    post "add/:product_id", to: "carts#add", as: :add_to
    delete "remove/:product_id", to: "carts#remove", as: :remove_from
    patch "update/:product_id", to: "carts#update_quantity", as: :update
  end

  # Orders
  resources :orders, only: [:index, :show, :new, :create]

  # Subscriptions
  resources :subscriptions, only: [:index, :new, :create] do
    member do
      patch :pause
      patch :resume
      patch :cancel
    end
  end

  # Stores
  resources :stores, only: [:index, :show] do
    resources :reservations, only: [:new, :create]
  end

  # Reservations management
  resources :reservations, only: [:index, :show] do
    member do
      patch :confirm
      patch :cancel
    end
  end
end
