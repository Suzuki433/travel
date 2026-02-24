Rails.application.routes.draw do
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"


  devise_scope :user do
    get '/users/sign_out' => 'devise/sessions#destroy'
  end

  resources :users, only: [:show]
  get "tweets/liked_search" => "tweets#liked_search", as: :liked_search_tweets
  
  get "tweets/user_like" => "tweets#user_like", as: :user_like_tweets

  get "tweets/search" => "tweets#search", as: :search_tweets

  resources :tweets do
    resources :likes, only: [:create, :destroy]
  end

  get "tweets/matome/:category" => "tweets#matome", as: :tweet_matome
  get "tweets/liked_matome/:user_id/:category" => "tweets#liked_matome", as: :tweet_liked_matome


  root 'tweets#index'
  
  
end
