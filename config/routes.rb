Rails.application.routes.draw do
  devise_for :users

  # Abas principais (cada escopo preenche o seu controller e as suas views)
  root "home#index"                                  # Pessoa 2
  get "calendar", to: "calendar#index"               # Pessoa 2
  resources :posts                                   # Pessoa 4
  resources :help_requests                           # Pessoa 5
  get "map", to: "shelters#index", as: :map          # Pessoa 6
  get "profile", to: "profiles#show", as: :profile   # Pessoa 3

  get "up" => "rails/health#show", as: :rails_health_check

  # PWA (Pessoa 6)
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
