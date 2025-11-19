Rails.application.routes.draw do
  root to: "flats#index"
  resource :flats
end
