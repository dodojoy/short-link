Rails.application.routes.draw do
  resources :users, only: [:new, :create]  
  resource :session                         
  resources :passwords, param: :token
  resources :shortened_urls, only: [:new, :create, :index]
  get '/:id', to: 'shortened_urls#show', as: :redirect_short
  root "shortened_urls#index"
end
