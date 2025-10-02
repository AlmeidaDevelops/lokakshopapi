class TiendasController < ApplicationController
  before_action :set_tienda, only: [:show, :update, :destroy]

  # GET /tiendas
  def index
    @tiendas = Tienda.all
    render json: @tiendas
  end

  # GET /tiendas/1
  def show
    render json: @tienda
  end

  # POST /tiendas
  def create
    @tienda = Tienda.new(tienda_params)

    if @tienda.save
      render json: @tienda, status: :created, location: @tienda
    else
      render json: @tienda.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /tiendas/1
  def update
    if @tienda.update(tienda_params)
      render json: @tienda
    else
      render json: @tienda.errors, status: :unprocessable_entity
    end
  end

  # DELETE /tiendas/1
  def destroy
    @tienda.destroy
  end

  private
    def set_tienda
      @tienda = Tienda.find(params[:id])
    end

    def tienda_params
      params.require(:tienda).permit(:nombre, :descripcion, :emoji_logo, :propetario_id, :categoria_principal_id)
    end
end