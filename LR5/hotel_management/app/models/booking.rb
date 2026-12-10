class Booking < ApplicationRecord
  belongs_to :room
  belongs_to :guest
  validates :check_in, :check_out, presence: { message: "обязательна" }
  validate :checkout_after_checkin

  private

  def checkout_after_checkin
    return unless check_in && check_out
    errors.add(:check_out, "должна быть позже даты заезда") if check_out <= check_in
  end
end
