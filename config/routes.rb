Rails.application.routes.draw do
  resources :users,
            path_names: { new: 'sign_up' }

  resources :books

  resource :session
  resources :passwords, param: :token

  root "homes#top"

  get "home/about", to: "homes#about", as: :about
end