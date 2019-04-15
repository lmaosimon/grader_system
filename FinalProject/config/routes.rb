Rails.application.routes.draw do
  resources :qualified_students
  resources :sections
  resources :admins
  resources :student_applications
  resources :professors
  resources :courses
  resources :students
  root "application#hello"
  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
