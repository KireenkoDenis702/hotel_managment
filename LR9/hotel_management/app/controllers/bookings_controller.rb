class BookingsController < ApplicationController
  before_action :set_booking, only: %i[show edit update destroy]
  before_action :load_options, only: %i[new create edit update]

  def index
    @bookings = Booking.includes(:room, :guest).order(:id)
  end

  def show; end

  def new
    @booking = Booking.new(room_id: params[:room_id])
  end

  def edit; end

  def create
    @booking = Booking.new(booking_params)
    if @booking.save
      redirect_to @booking, notice: "Бронирование создано"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @booking.update(booking_params)
      redirect_to @booking, notice: "Бронирование обновлено", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @booking.destroy!
    redirect_to bookings_path, status: :see_other, notice: "Бронирование удалено"
  end

  private

  def set_booking
    @booking = Booking.find(params[:id])
  end

  def load_options
    @rooms = Room.order(:number)
    @guests = Guest.order(:name)
  end

  def booking_params
    params.require(:booking).permit(:room_id, :guest_id, :check_in, :check_out, :status)
  end
end
