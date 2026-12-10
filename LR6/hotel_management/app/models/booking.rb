class Booking < ApplicationRecord
  belongs_to :room
  belongs_to :guest
  validates :check_in, :check_out, presence: { message: "обязательна" }
  validate :checkout_after_checkin

  before_validation :set_default_status, on: :create
  before_save :ensure_room_available

  scope :overlapping, ->(from, to) { where("check_in < ? AND check_out > ?", to, from) }

  private

  def set_default_status
    self.status = "pending" if status.blank?
  end

  def ensure_room_available
    return unless room && check_in && check_out
    # Блокировка строки номера в транзакции сохранения предотвращает гонку.
    room.lock!
    conflicts = Booking.where(room_id: room_id).overlapping(check_in, check_out)
    conflicts = conflicts.where.not(id: id) if persisted?
    if conflicts.exists?
      errors.add(:base, "Номер уже забронирован на выбранные даты")
      throw :abort
    end
  end

  def checkout_after_checkin
    return unless check_in && check_out
    errors.add(:check_out, "должна быть позже даты заезда") if check_out <= check_in
  end
end
