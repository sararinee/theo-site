Rails.application.routes.draw do
  root "home#index"
  get "/about", to: "home#about", as: :about
  get "/treat", to: "home#treat", as: :treat
  get "/mood", to: "home#mood", as: :mood
  get "/overfeed", to: "home#overfeed", as: :overfeed

  resources :notes, except: [ :show ] do
    member do
      post :like
    end
    collection do
      get :top
    end
  end
end
