class AddDateToRooms < ActiveRecord::Migration[7.2]
  def change
    add_column :rooms, :start_date, :datetime
    add_column :rooms, :end_date, :datetime
  end
end
