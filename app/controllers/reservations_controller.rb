class ReservationsController < ApplicationController
  before_action :authenticate_user!

  def index
    @room = Room.find(params[:room_id])
    @reservations = @room.reservations
  end

  def create
    @room = Room.find(params[:room_id])
    @reservation = @room.reservations.new(reservation_params)

    if @reservation.valid?
      render :confirm
    else
      flash.now[:alert] = "予約情報が不足しています"
      render "rooms/show"
    end
  end

  def edit
    @room = Room.find(params[:room_id])
    @reservation = Reservation.find(params[:id])
  end

  def update
    @reservation = Reservation.find(params[:id])

    if @reservation.update(reservation_params)
      redirect_to mypage_path, notice: "予約を更新しました"
    else
      render :edit
    end
  end

  def destroy
    @reservation = Reservation.find(params[:id])
    @reservation.destroy
    redirect_to mypage_path, notice: "予約を取り消しました"
  end

  def confirm
    @room = Room.find(params[:room_id])
    @reservation = @room.reservations.new(reservation_params)

    @reservation.user = current_user

    if @reservation.invalid?
      flash.now[:alert] = "入力内容に誤りがあります"
      return render "rooms/show", status: :unprocessable_entity
    end

    session[:reservation] = reservation_params

      start_date = Date.parse(@reservation.start_date.to_s)
      end_date = Date.parse(@reservation.end_date.to_s)

      @days = (end_date - start_date).to_i

      @total_price = @room.price * @days * @reservation.number_of_guests.to_i
  end

  def complete
    @room = Room.find(params[:room_id])
    @reservation = @room.reservations.new(session[:reservation])

    @reservation.user = current_user

    if @reservation.save
      session.delete(:reservation)
      redirect_to mypage_path, notice: "予約が完了しました"
    else
      render :confirm
    end
  end

  def mypage
    @reservations = current_user.reservations
  end

  private

  def reservation_params
    params.require(:reservation).permit(:number_of_guests, :start_date, :end_date)
  end
end
