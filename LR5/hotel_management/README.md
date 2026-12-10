# hotel_management — ЛР 5

Вариант 1, номер по списку 9. Система управления проживанием в отеле. Ruby 3.3.0, Rails 7.1.6, PostgreSQL, Slim.

## Выполненная работа: ActiveRecord: валидации
Валидации Room, Guest, Booking; уникальные индексы для номера и email; собственная проверка дат.

## Запуск (Linux / WSL)

```bash
bundle install
bin/rails db:create db:migrate db:seed
bin/rails server
```

http://localhost:3000. Для подключения к PostgreSQL при необходимости задайте DB_HOST, DB_PORT, DB_USER, DB_PASSWORD. После распаковки в Windows/WSL при необходимости `chmod +x bin/*`. Содержимое проекта соответствует этапу 5; не требуется распаковывать предыдущие архивы поверх него.

## Проверка задания
`bin/rails runner script/lab5_check.rb` — попытки сохранить три невалидных объекта. Методичка, стр. 54–59.

## Статус проверки
Исходный код подготовлен по методичке RoR_all_lab.pdf. Синтаксис Ruby проверен локально. Полноценный запуск Rails, миграций, JavaScript и тестов с PostgreSQL не выполнен в среде подготовки: отсутствуют необходимые гемы и сервер PostgreSQL. Результаты тестов не имитировались.
