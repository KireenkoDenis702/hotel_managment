Rails.application.routes.draw do
  resources :rooms
  resources :guests
  resources :bookings
  root "pages#home"
  get "home", to: "pages#home", as: :home
  get "about", to: "pages#about", as: :about
  get "contact", to: "pages#contact", as: :contact
end
