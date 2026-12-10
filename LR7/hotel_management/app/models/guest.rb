require "uri"

class Guest < ApplicationRecord
  has_many :bookings
  validates :email, presence: { message: "обязателен" }, uniqueness: { message: "уже используется" }, format: { with: URI::MailTo::EMAIL_REGEXP, message: "имеет неверный формат" }

end
