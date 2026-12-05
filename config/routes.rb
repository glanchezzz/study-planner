Rails.application.routes.draw do
  root "dashboard#index"
  resources :subjects, only: :create
  resources :study_sessions, only: :create
  resources :assignments, only: :create do
    patch :complete, on: :member
    patch :reopen, on: :member
  end
  get "up" => "rails/health#show", as: :rails_health_check
end
