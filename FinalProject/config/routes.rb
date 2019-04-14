Rails.application.routes.draw do
  resources :admins
  resources :student_applications
  resources :qualified_students
  resources :professors
  resources :sections
  resources :courses
  resources :students
  root "application#hello"
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
