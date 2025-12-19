Rails.application.routes.draw do
  get 'favorites/index'
  get 'shops/index'
  resources :favorites, only: [:index, :create, :destroy]
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check
  get "map", to:'shops#index'
  get "list", to:'favorites#index'
  get "setting", to:'shops#setting'
  root 'shops#index'
  # Defines the root path route ("/")
  # root "posts#index"
end
