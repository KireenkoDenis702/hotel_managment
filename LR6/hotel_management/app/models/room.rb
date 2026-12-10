class Room < ApplicationRecord
  has_many :bookings
  validates :number, presence: { message: "обязателен" }, uniqueness: { message: "уже занят" }
  validates :price_per_night, numericality: { greater_than: 0, message: "должна быть больше нуля" }
  validates :capacity, numericality: { only_integer: true, greater_than: 0, message: "должна быть положительным целым числом" }
end
