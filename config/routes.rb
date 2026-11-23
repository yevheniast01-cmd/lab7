Rails.application.routes.draw do
  devise_for :users
  get 'up' => 'rails/health#show', as: :rails_health_check

  root 'pages#home'
  get  'about', to: 'pages#about'
  get  'wish',  to: 'wishes#new',    as: :wish
  post 'wish',  to: 'wishes#create', as: :wish_submit

  resources :lessons
  resources :time_slots
  resources :classrooms
  resources :subjects
  resources :teachers

  resources :study_groups do
    resources :lessons, only: [:create, :destroy], controller: 'group_lessons'
  end
end