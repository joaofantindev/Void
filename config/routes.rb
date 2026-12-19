Rails.application.routes.draw do
  root "home#index"

  post "register", to: "registrations#create", as: :register
  post "login",    to: "sessions#create",      as: :login
  delete "logout", to: "sessions#destroy",      as: :logout

  get "painel", to: "dashboard#index", as: :dashboard
end
