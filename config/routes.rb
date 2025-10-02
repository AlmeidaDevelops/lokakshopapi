# config/routes.rb

Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # --- API Routes Scope ---
  # Agrupamos todas las rutas de la API bajo el prefijo /api, 
  # y configuramos el formato de respuesta por defecto a JSON.
  scope :api, defaults: { format: :json } do
    # Utilizamos 'except: [:new, :edit]' para generar las 5 rutas CRUD:
    # index (GET), show (GET), create (POST), update (PATCH/PUT), destroy (DELETE)
    
    resources :usuarios, except: [:new, :edit]
    resources :categoria_tiendas, except: [:new, :edit]
    resources :categoria_productos, except: [:new, :edit]
    resources :tiendas, except: [:new, :edit]
    resources :productos, except: [:new, :edit]
    resources :pedidos, except: [:new, :edit]
    resources :resenas, except: [:new, :edit]
  end

  # Opcionalmente, defines una ruta raíz para la aplicación web principal.
  # root "home#index" 
end