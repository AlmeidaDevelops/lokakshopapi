class ResenasController < ApplicationController
  before_action :set_resena, only: [:show, :update, :destroy]

  # GET /resenas
  def index
    @resenas = Resena.all
    render json: @resenas
  end

  # GET /resenas/1
  def show
    render json: @resena
  end

  # POST /resenas
  def create
    @resena = Resena.new(resena_params)

    if @resena.save
      render json: @resena, status: :created, location: @resena
    else
      render json: @resena.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /resenas/1
  def update
    if @resena.update(resena_params)
      render json: @resena
    else
      render json: @resena.errors, status: :unprocessable_entity
    end
  end

  # DELETE /resenas/1
  def destroy
    @resena.destroy
  end

  private
    def set_resena
      # La llave primaria de resena es 'pedido_id'
      @resena = Resena.find(params[:id])
    end

    def resena_params
      # El id de la reseña es el mismo que el del pedido
      params.require(:resena).permit(:pedido_id, :calificacion, :comentario)
    end
end