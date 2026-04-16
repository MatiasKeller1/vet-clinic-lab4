class AppointmentsController < ApplicationController
  # GET /appointments
  # Precargamos pet, vet y treatments para evitar N+1.
  # Ordenamos por fecha descendente (lo más reciente primero).
  def index
    @appointments = Appointment.includes(:pet, :vet).order(date: :desc)
  end

  # GET /appointments/:id
  def show
    @appointment = Appointment.find(params[:id])
  end
end
