
Rails.application.routes.draw do
  post '/signup',        to: 'auth#signup'
  post '/login',         to: 'auth#login'
  post '/refresh_token', to: 'auth#refresh'
  get  '/health',        to: 'health#show'

  resources :claims, only: [:create, :show] do
    member do
      put :review
      put :settle
    end
  end
end
