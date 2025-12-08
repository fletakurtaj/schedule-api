Rails.application.routes.draw do
  resources :appointments do
    collection do
      get :upcoming
      get :by_status
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
