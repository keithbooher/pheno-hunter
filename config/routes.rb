Rails.application.routes.draw do
  devise_for :users
  root to: "dashboard#index"

  resources :strains
  resources :plants do
    resource :genetic_profile, only: [:show, :edit, :update] do
      resources :trait_expressions, only: [:new, :create, :destroy]
    end
    member do
      post :promote_to_keeper
    end
  end
  resources :grows do
    resources :environment_logs, only: [:new, :create, :index]
    resources :feed_events, only: [:new, :create, :index] do
      resources :feed_products, only: [:new, :create]
    end
    resources :training_events, only: [:new, :create]
    resources :grow_plants, only: [:create, :destroy]
  end
  resources :pheno_hunts do
    resources :pheno_hunt_plants, only: [:index, :update] do
      resources :pheno_scores, only: [:new, :create]
    end
    member do
      get :compare
      get :board
    end
  end
  resources :crosses do
    resources :seed_batches, only: [:new, :create]
    resources :predictions, only: [:new, :create, :show]
  end
  resources :rubrics
  resources :traits
  get '/punnett', to: 'punnett#index'
  post '/punnett/calculate', to: 'punnett#calculate'
end
