ActiveTranslate::Engine.routes.draw do
  resources :entries, only: [:create] do
    member do
      patch :verify
      patch :ignore
    end
  end
  
  root to: "dashboard#index"
end
