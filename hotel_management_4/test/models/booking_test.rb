require "test_helper"

class BookingTest < ActiveSupport::TestCase
  test "номер, гость и бронирование сохраняются и читаются" do
    room = Room.create!(number: "T101", room_type: "single", price_per_night: 3500.50, capacity: 1)
    guest = Guest.create!(name: "Тестовый гость", email: "test@example.com", phone: "+7 000 000-00-00")
    booking = Booking.create!(room: room, guest: guest, check_in: Date.new(2027, 1, 10), check_out: Date.new(2027, 1, 12), status: "confirmed")
    assert_equal "T101", Room.find(room.id).number
    assert_equal BigDecimal("3500.50"), room.reload.price_per_night
    assert_equal "test@example.com", Guest.find(guest.id).email
    assert_equal room, Booking.find(booking.id).room
    assert_equal guest, booking.guest
  end
end
