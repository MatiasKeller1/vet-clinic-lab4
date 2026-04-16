Rails.application.routes.draw do
  # Rutas RESTful limitadas a index y show (solo lectura, sin CRUD)
  resources :owners,       only: [:index, :show]
  resources :pets,         only: [:index, :show]
  resources :vets,         only: [:index, :show]
  resources :appointments, only: [:index, :show]

  # Health check endpoint de Rails (viene por defecto, no tocar)
  get "up" => "rails/health#show", as: :rails_health_check

  # Ruta raíz: al visitar http://localhost:3000/ se muestra el índice de Owners
  root "owners#index"
end
