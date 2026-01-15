Rails.application.routes.draw do
  get "buses/index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # API routes
  namespace :api do
    namespace :v1 do
      resources :bus_stops, only: %i[show index] do
        member do
          get :services
          get :sync
        end
      end
    end
  end

  # Defines the root path route ("/")
  root "buses#index"
end
