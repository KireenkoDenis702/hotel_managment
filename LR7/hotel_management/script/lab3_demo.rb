# Запуск: bin/rails runner script/lab3_demo.rb
# Демонстрация выполняется в транзакции; записи удаляются откатом.
ActiveRecord::Base.transaction do
  room1 = Room.create!(number: "DEMO-101", room_type: "single", price_per_night: 3500.00, capacity: 1)
  room2 = Room.create!(number: "DEMO-102", room_type: "double", price_per_night: 4800.00, capacity: 2)
  guest1 = Guest.create!(name: "Демо Гость 1", email: "demo1@example.com", phone: "000-001")
  guest2 = Guest.create!(name: "Демо Гость 2", email: "demo2@example.com", phone: "000-002")
  first = Booking.create!(room: room1, guest: guest1, check_in: Date.new(2027, 1, 10), check_out: Date.new(2027, 1, 12), status: "confirmed")
  second = Booking.create!(room: room2, guest: guest2, check_in: Date.new(2027, 1, 12), check_out: Date.new(2027, 1, 14), status: "pending")
  puts Room.where(id: [room1.id, room2.id]).pluck(:number, :room_type, :price_per_night, :capacity).inspect
  puts Guest.where(id: [guest1.id, guest2.id]).pluck(:name, :email).inspect
  puts Booking.where(id: [first.id, second.id]).pluck(:room_id, :guest_id, :check_in, :check_out, :status).inspect
  raise ActiveRecord::Rollback
end
