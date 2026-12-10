class BookingsController < ApplicationController
  def index
    @bookings = Booking.order(:id)
  end

  def show
    @booking = Booking.find(params[:id])
  end
end
