class HomesController < ApplicationController
  def top
    @rooms = Room.all

    if params[:area].present?
      @rooms = @rooms.where("name LIKE ?", "%#{params[:area]}%")
    end
  end
end
