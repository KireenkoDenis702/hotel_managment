class GuestsController < ApplicationController
  def index
    @guests = Guest.order(:id)
  end

  def show
    @guest = Guest.find(params[:id])
  end
end
