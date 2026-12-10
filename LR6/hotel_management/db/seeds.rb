# ЛР 4. Начальное наполнение; повторный запуск не создаёт дубликаты.
ActiveRecord::Base.transaction do
  room_data = [
    ["101", "single", "3500.00", 1],
    ["102", "double", "4800.00", 2],
    ["201", "twin", "5100.00", 2],
    ["202", "family", "7200.00", 4],
    ["301", "suite", "9800.00", 2]
  ]
  rooms = room_data.map do |number, room_type, price, capacity|
    room = Room.find_or_initialize_by(number: number)
    room.update!(room_type: room_type, price_per_night: price, capacity: capacity)
    room
  end

  guest_data = [
    ["Анна Иванова", "anna@example.com", "000-001"],
    ["Иван Петров", "ivan@example.com", "000-002"],
    ["Мария Смирнова", "maria@example.com", "000-003"]
  ]
  guests = guest_data.map do |name, email, phone|
    guest = Guest.find_or_initialize_by(email: email)
    guest.update!(name: name, phone: phone)
    guest
  end

  booking_data = [
    [rooms[0], guests[0], Date.new(2027, 1, 10), Date.new(2027, 1, 13), "confirmed"],
    [rooms[1], guests[1], Date.new(2027, 1, 15), Date.new(2027, 1, 18), "pending"]
  ]
  booking_data.each do |room, guest, check_in, check_out, status|
    booking = Booking.find_or_initialize_by(room: room, guest: guest, check_in: check_in, check_out: check_out)
    booking.update!(status: status)
  end
end
puts "Номера: #{Room.count}; гости: #{Guest.count}; бронирования: #{Booking.count}"
