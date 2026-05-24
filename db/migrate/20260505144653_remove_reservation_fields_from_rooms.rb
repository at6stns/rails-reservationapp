class RemoveReservationFieldsFromRooms < ActiveRecord::Migration[7.2]
  def change
    remove_column :rooms, :number_of_guests, :integer
    remove_column :rooms, :start_date, :date
    remove_column :rooms, :end_date, :date
  end
end
