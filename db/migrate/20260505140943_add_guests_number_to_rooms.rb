class AddGuestsNumberToRooms < ActiveRecord::Migration[7.2]
  def change
    add_column :rooms, :number_of_guests, :integer
  end
end
