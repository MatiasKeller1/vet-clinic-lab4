class VetsController < ApplicationController
  # GET /vets
  def index
    @vets = Vet.order(:last_name, :first_name)
  end

  # GET /vets/:id
  def show
    @vet = Vet.find(params[:id])
  end
end
