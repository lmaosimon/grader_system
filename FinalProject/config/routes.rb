Rails.application.routes.draw do
  get "welcome/index"
  devise_for :users, :controllers => { registrations: "registrations" }

  resources :student_applications do
    collection do
      get "pending" # generate  get "/products/most_popular"
    end
  end

  resources :qualified_students
  resources :sections
  resources :student_applications
  resources :courses

  resources :student_applications do
    member do
      get "approve"
    end
  end

  resources :sections do
    member do
      get "application"
    end
  end
  resources :student_applications do
    member do
      get "reject"
    end
  end
  resources :sections do
    member do
      get "apply"
    end
  end
  resources :sections do
    member do
      get "approval"
    end
  end

  root "welcome#index"

  # For details on the DSL available within this file, see http://guides.rubyonrails.org/routing.html
end
