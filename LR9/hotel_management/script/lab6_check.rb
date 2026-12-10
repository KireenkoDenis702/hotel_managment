Booking.transaction do
  room = Room.create!(number: "DEMO-CALLBACK", room_type: "single", price_per_night: 1000, capacity: 1)
  guest = Guest.first!
  first = Booking.create!(room: room, guest: guest, check_in: Date.new(2027, 3, 1), check_out: Date.new(2027, 3, 5))
  raise "Статус не установлен" unless first.status == "pending"
  second = Booking.new(room: room, guest: guest, check_in: Date.new(2027, 3, 3), check_out: Date.new(2027, 3, 7))
  raise "Пересечение не обнаружено" if second.save
  puts first.status, second.errors.full_messages
  raise ActiveRecord::Rollback
end
