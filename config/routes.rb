Rails.application.routes.draw do
  # Autodialer routes
  resources :autodialer, only: [:index] do
    collection do
      post :call
    end
  end

  # Set dashboard as homepage
  root 'autodialer#index'
  post 'make_call', to: 'autodialer#create'
  
  resources :autodialer, only: [:index] do
    collection do
      post :call
      post :ai_command
    end
  end
end
