ActiveTranslate::Engine.routes.draw do
  resources :entries, only: [ :create, :show, :edit, :update ] do
    member do
      patch :verify
      patch :ignore
    end
  end

  root to: "dashboard#index", as: :dashboard
end
