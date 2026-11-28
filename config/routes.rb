Rails.application.routes.draw do
  devise_for :users, controllers: { registrations: "users/registrations" }

  # ---------- Pessoa 1: Clima e alertas ----------
  post "demo/storm", to: "demo#storm", as: :demo_storm
  namespace :admin do
    resources :alerts, only: :index
    post "forecasts/refresh", to: "alerts#refresh", as: :refresh_forecasts
  end

  # ---------- Pessoa 2: Início, calendário, relatório e checklist ----------
  root "home#index"
  get "calendar", to: "calendar#index"
  resources :forecasts, only: :show
  get "checklist", to: "checklists#show", as: :checklist
  patch "checklist/items/:checklist_item_id", to: "checks#update", as: :toggle_checklist_item

  # ---------- Pessoa 3: Contas e perfil ----------
  get "profile", to: "profiles#show", as: :profile

  # ---------- Pessoa 4: Mural e moderação ----------
  resources :posts do
    resources :reports, only: :create
  end
  get "moderation", to: "moderation#index", as: :moderation
  patch "moderation/:id/restore", to: "moderation#restore", as: :restore_post

  # ---------- Pessoa 5: Pedidos de ajuda ----------
  resources :help_requests, only: %i[index show new create] do
    resources :help_offers, only: :create
    patch :resolve, on: :member
  end

  # ---------- Pessoa 6: App web, notificações e abrigos ----------
  get "map", to: "shelters#index", as: :map
  resources :push_subscriptions, only: :create
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # ---------- Mockup visual do Alerta Clima (só para referência de design) ----------
  get "mockup", to: "mockup#show", as: :mockup

  get "up" => "rails/health#show", as: :rails_health_check
end
