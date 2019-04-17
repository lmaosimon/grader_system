Rails.application.routes.draw do
  get "welcome/index"
  devise_for :users, :controllers => { registrations: "registrations" }
  resources :qualified_students
  resources :sections
  resources :student_applications
  resources :professors
  resources :courses
  resources :students
  root "welcome#index"

  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
