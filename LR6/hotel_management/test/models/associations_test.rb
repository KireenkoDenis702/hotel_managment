require "test_helper"

class AssociationsTest < ActiveSupport::TestCase
  test "двусторонние ассоциации и внешние ключи" do
    room = Room.create!(number: "A101", room_type: "single", price_per_night: 3500, capacity: 1)
    guest = Guest.create!(name: "Проверка", email: "association@example.com", phone: "000-003")
    booking = Booking.create!(room: room, guest: guest, check_in: Date.new(2027, 1, 10), check_out: Date.new(2027, 1, 12), status: "confirmed")
    assert_includes room.bookings, booking
    assert_includes guest.bookings, booking
    assert_equal room, booking.room
    assert_equal guest, booking.guest
    assert ActiveRecord::Base.connection.foreign_key_exists?(:bookings, :rooms)
    assert ActiveRecord::Base.connection.foreign_key_exists?(:bookings, :guests)
  end

  test "seed создаёт ожидаемые записи без дублирования" do
    counts = [Room.count, Guest.count, Booking.count]
    Rails.application.load_seed
    assert_equal counts.zip([5, 3, 2]).map(&:sum), [Room.count, Guest.count, Booking.count]
    first_counts = [Room.count, Guest.count, Booking.count]
    Rails.application.load_seed
    assert_equal first_counts, [Room.count, Guest.count, Booking.count]
    assert_equal 1, Room.find_by!(number: "101").bookings.count
    assert_equal 1, Guest.find_by!(email: "anna@example.com").bookings.count
  end
end
