class CategoriaTiendasController < ApplicationController
  before_action :set_categoria_tienda, only: [:show, :update, :destroy]

  # GET /categoria_tiendas
  def index
    @categoria_tiendas = CategoriaTienda.all
    render json: @categoria_tiendas
  end

  # GET /categoria_tiendas/1
  def show
    render json: @categoria_tienda
  end

  # POST /categoria_tiendas
  def create
    @categoria_tienda = CategoriaTienda.new(categoria_tienda_params)

    if @categoria_tienda.save
      render json: @categoria_tienda, status: :created, location: @categoria_tienda
    else
      render json: @categoria_tienda.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /categoria_tiendas/1
  def update
    if @categoria_tienda.update(categoria_tienda_params)
      render json: @categoria_tienda
    else
      render json: @categoria_tienda.errors, status: :unprocessable_entity
    end
  end

  # DELETE /categoria_tiendas/1
  def destroy
    @categoria_tienda.destroy
  end

  private
    def set_categoria_tienda
      @categoria_tienda = CategoriaTienda.find(params[:id])
    end

    def categoria_tienda_params
      params.require(:categoria_tienda).permit(:id, :nombre, :emoji_icono)
    end
end