room = Room.new(number: "INVALID", price_per_night: -50, capacity: 2)
guest = Guest.new(email: "bad-address")
booking = Booking.new(room: Room.first, guest: Guest.first, check_in: Date.new(2027, 2, 5), check_out: Date.new(2027, 2, 4))
[room, guest, booking].each do |record|
  raise "Некорректная запись сохранена" if record.save
  puts "#{record.class}: #{record.errors.full_messages.join('; ')}"
end
