class RoomsController < ApplicationController
  def index
    @rooms = Room.order(:id)
  end

  def show
    @room = Room.find(params[:id])
  end
end
