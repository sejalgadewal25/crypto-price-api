Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  require 'sidekiq/web'
  mount Sidekiq::Web => '/sidekiq'

  get '/prices/:symbol', to: 'prices#show'
end