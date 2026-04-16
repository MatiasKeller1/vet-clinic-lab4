class PetsController < ApplicationController
  # GET /pets
  # Lista todas las mascotas. Precargamos el owner para evitar N+1
  # en la columna "owner name" de la tabla.
  def index
    @pets = Pet.includes(:owner).order(:name)
  end

  # GET /pets/:id
  def show
    @pet = Pet.find(params[:id])
  end
end
