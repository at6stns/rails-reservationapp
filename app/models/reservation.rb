class Reservation < ApplicationRecord
  belongs_to :room
  belongs_to :user

  def total_price
    return 0 unless start_date && end_date && number_of_guests

    days = (end_date.to_date - start_date.to_date).to_i
    return 0 if days <= 0
    room.price * days * number_of_guests
  end

  validates :start_date, :end_date, :number_of_guests, presence: true

  validate :end_date_after_start_date
    def end_date_after_start_date
      return if start_date.blank? || end_date.blank?
      if end_date < start_date
        errors.add(:end_date, "チェックアウト日はチェックイン日より後にしてください")
      end
    end

  validate :start_date_cannot_be_in_the_past
    def start_date_cannot_be_in_the_past
      return if start_date.blank?
      if start_date.to_date < Date.today
        errors.add(:start_date, "チェックイン日は今日以降を選択してください")
      end
    end

  validates :number_of_guests, presence: true, numericality: { greater_than_or_equal_to: 1 }
end
