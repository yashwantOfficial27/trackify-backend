Rails.application.routes.draw do
  # get "tasks/create"
  # get "tasks/index"
  # get "tasks/show"
  # get "project/index"
  # post "project/create", as: :projectCreate
  # get "project/show"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  resources :projects do
    resources :tasks
  end

  post "webhooks/task_status", to: "webhooks#task_status"
  post "webhooks/task_status_via_webhook", to: "webhooks#task_status_via_webhook"
  # post "/login", to: "authentication#login"
  post "/login", to: "authentication#login"

  require "sidekiq/web"

  mount Sidekiq::Web => "/sidekiq"
end
