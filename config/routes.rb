Rails.application.routes.draw do
  devise_for :users

  # Namespace all friends-related routes
  namespace :friends_app do
    resources :friends
  end

  get "home/index"
  get "home/about"

  # Set a default root
  root "friends#index"
end
