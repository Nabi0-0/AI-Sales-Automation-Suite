Rails.application.routes.draw do
  # Root path - main dashboard
  root 'autodialer#index'

  # Autodialer routes
  resources :autodialer, only: [:index] do
    collection do
      post :call
      post :ai_command
    end
  end

  # AI Blog Generator routes
  resources :blogs, only: [:new, :create, :show] do
    collection do
      get :generate  # optional route for AI blog generation form
      post :generate_content  # optional if your AI service posts content
    end
  end
end
