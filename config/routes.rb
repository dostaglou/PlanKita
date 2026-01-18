Rails.application.routes.draw do
  resource :session
  get "sign_up" => "registrations#new"
  post "sign_up" => "registrations#create"
  resources :passwords, param: :token
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  get "dashboard" => "dashboard#index"
  get "calendar" => "calendar#month"
  get "calendar/day" => "calendar#day", as: :calendar_day
  resources :tasks, only: [ :index, :create, :edit, :update, :destroy ]
  resources :events
  get "settings" => "settings#show"
  root "home#index"
end
