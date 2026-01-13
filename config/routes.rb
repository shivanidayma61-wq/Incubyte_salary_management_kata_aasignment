Rails.application.routes.draw do
  resources :employees do
    member do
      get :salary
    end
  end
  get "/metrics/country/:country", to: "metrics#country"
  get "/metrics/job_title/:job_title", to: "metrics#job_title"

end
