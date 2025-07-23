# config/routes.rb
Rails.application.routes.draw do
  # Root route
  root 'home#index'
  
  # Home routes
  get 'about', to: 'home#about'
  
  # Resource routes
  resources :books do
    member do
      get :reviews
    end
  end
  
  resources :authors
  resources :publishers
  resources :genres
  
  # Custom route for genre books to match view expectations
  get 'genres/:id/books', to: 'genres#books', as: :genre_books
  
  resources :reading_lists
  resources :reviews, only: [:index, :show]
end