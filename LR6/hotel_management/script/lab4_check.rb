# Запуск после bin/rails db:seed
puts "Номера: #{Room.count}; гости: #{Guest.count}; бронирования: #{Booking.count}"
room = Room.find_by!(number: "101")
guest = Guest.find_by!(email: "anna@example.com")
puts "Бронирования номера #{room.number}: #{room.bookings.pluck(:id, :status).inspect}"
puts "Бронирования гостя #{guest.name}: #{guest.bookings.pluck(:id, :status).inspect}"
Booking.includes(:room, :guest).find_each do |booking|
  puts "#{booking.room.number} | #{booking.guest.name} | #{booking.check_in} - #{booking.check_out} | #{booking.status}"
end
raise "Связи не найдены" unless room.bookings.exists? && guest.bookings.exists?
