Rails.application.routes.draw do
  root "dashboard#index"
  resource :reports, only: :show
  resource :instructor_portal, only: :show

  resources :courses do
    resources :enrollments, only: :create
    resources :lesson_sessions, only: :create
  end

  resources :students do
    resources :student_notes, only: :create
  end

  resources :enrollments, only: [ :update, :destroy ]
  resources :payments, only: :update
  resources :attendances, only: :update
  resources :notifications, only: :update

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
