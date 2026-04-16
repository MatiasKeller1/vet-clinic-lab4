class OwnersController < ApplicationController
  # GET /owners
  # Lista todos los dueños. Usamos includes(:pets) para evitar el problema N+1
  # cuando la vista pida owner.pets.count por cada fila.
  def index
    @owners = Owner.includes(:pets).order(:last_name, :first_name)
  end
 
  # GET /owners/:id
  # Muestra el detalle de un dueño y sus mascotas.
  def show
    @owner = Owner.find(params[:id])
  end
end
 