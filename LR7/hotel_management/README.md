# hotel_management — ЛР 7

Вариант 1, номер по списку 9. Система управления проживанием в отеле. Ruby 3.3.0, Rails 7.1.6, PostgreSQL, Slim.

## Выполненная работа: Route-map, importmap, REST, JS/CSS
Объявлены REST-ресурсы, подключены Bootstrap и jQuery через CDN (допустимо общими указаниями), importmap и навигация. Списки и детали доступны; остальные REST-действия реализуются в следующих этапах.

## Запуск (Linux / WSL)

```bash
bundle install
bin/rails db:create db:migrate db:seed
bin/rails server
```

http://localhost:3000. Для подключения к PostgreSQL при необходимости задайте DB_HOST, DB_PORT, DB_USER, DB_PASSWORD. После распаковки в Windows/WSL при необходимости `chmod +x bin/*`. Содержимое проекта соответствует этапу 7; не требуется распаковывать предыдущие архивы поверх него.

## Проверка задания
`bin/rails routes` — маршруты rooms, guests, bookings; открыть `/rooms`, `/guests`, `/bookings`. Для CDN нужен интернет. Методичка, стр. 82–87.

## Статус проверки
Исходный код подготовлен по методичке RoR_all_lab.pdf. Синтаксис Ruby проверен локально. Полноценный запуск Rails, миграций, JavaScript и тестов с PostgreSQL не выполнен в среде подготовки: отсутствуют необходимые гемы и сервер PostgreSQL. Результаты тестов не имитировались.
