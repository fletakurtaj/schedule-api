class AppointmentsController < ApplicationController
  def index
    appointments = Appointment.all
    render json: appointments
  end

  def show
    appointment = Appointment.find(params[:id])
    render json: appointment
  end

  def create
    appointment = Appointment.new(appointment_params)
    if appointment.save
      render json: appointment, status: :created
    else
      render json: { errors: appointment.errors }, status: :unprocessable_entity
    end
  end

  def update
    appointment = Appointment.find(params[:id])
    if appointment.update(appointment_params)
      render json: appointment
    else
      render json: { errors: appointment.errors }, status: :unprocessable_entity
    end
  end

  def destroy
    appointment = Appointment.find(params[:id])
    appointment.destroy
    head :no_content
  end

  def upcoming
  appointments = Appointment.where("starts_at > ?", Time.current).order(:starts_at)
  render json: appointments
end

def by_status
  appointments = Appointment.where(status: params[:status])
  render json: appointments
end

  private

  def appointment_params
  params.require(:appointment).permit(
    :title,
    :starts_at,
    :ends_at,
    :status,
    :client_name,
    :client_email,
    :notes
  )
end

end
Rails.application.routes.draw do
  resources :appointments
end
