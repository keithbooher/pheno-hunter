Rails.application.routes.draw do
  devise_for :users
  root to: "pages#app"

  resources :strains
  resources :plants do
    member do
      post :promote_to_keeper
    end
    resource :genetic_profile, only: [:show, :update] do
      resources :trait_expressions, only: [:index, :create, :destroy]
    end
  end
  resources :grows do
    resources :environment_logs, only: [:index, :create]
    resources :feed_events, only: [:index, :create]
    resources :training_events, only: [:index, :create]
    resources :grow_plants, only: [:create, :destroy]
  end
  resources :pheno_hunts do
    member do
      get :board
      get :compare
    end
    resources :pheno_hunt_plants, only: [:index, :update] do
      resources :pheno_scores, only: [:create]
    end
  end
  resources :crosses do
    resources :seed_batches, only: [:index, :create]
    resources :predictions, only: [:create, :show]
  end
  resources :rubrics
  resources :traits

  get '/dashboard', to: 'dashboard#index'
  post '/punnett/calculate', to: 'punnett#calculate'

  # Catch-all to serve the React SPA shell for client-side routes
  get '*path', to: 'pages#app', constraints: lambda { |req|
    req.format.html? &&
      !req.path.start_with?('/rails/', '/assets/', '/vite-dev/', '/vite/', '/users/')
  }
end
