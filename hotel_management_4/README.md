# hotel_management

**Современные фреймворки в веб-разработке · ЛР 1–4 · вариант 1**

Система управления проживанием в отеле. Номер по списку: 9. Формула варианта: `9 % 3 + 1 = 1`.

Основание: `RoR_all_lab.pdf`, страницы 2–6, 13–18, 27–32, 41–46, 219–220. Каркас адаптирован из преподавательского `Проект_3.zip`. Ruby 3.3.0 (как в каркасе), Rails 7.1.6, PostgreSQL, Slim.

## Запуск (Linux / WSL)

Из каталога `hotel_management` при установленном Ruby и запущенном PostgreSQL:

```bash
bundle install
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
bin/rails server
```

Откройте http://localhost:3000. Страницы: `/`, `/home`, `/about`, `/contact`. Контакты учебные. Если PostgreSQL настроен на TCP или другого пользователя, задайте `DB_HOST`, `DB_PORT`, `DB_USER`, `DB_PASSWORD` в окружении. Пароли в Git не хранятся.

## Четыре этапа

| Метка Git | Результат |
|---|---|
| `lab1` | HomeController, root, приветствие, текущее время, PostgreSQL |
| `lab2` | PagesController, Slim, Home/About/Contact, общий layout, частичная навигация |
| `lab3` | Room, Guest, Booking, миграции, проверка записей |
| `lab4` | Ассоциации и seed: 5 номеров, 3 гостя, 2 бронирования |

## Проверка

```bash
bin/rails runner script/lab3_demo.rb
bin/rails runner script/lab4_check.rb
RAILS_ENV=test bin/rails db:create db:migrate
bin/rails test
```

`lab3_demo.rb` создаёт и читает две записи каждого типа внутри транзакции с откатом, чтобы не изменять итоговое наполнение. `lab4_check.rb` выводит связанные записи. Повторный запуск `db:seed` не дублирует учебные записи. Поле `room_type` вместо зарезервированного ActiveRecord поля `type` предотвращает включение STI.

## Сдача

`git log --oneline --decorate` показывает четыре коммита. Подробные инструкции по установке, проверке этапов и публикации находятся в файле `Инструкция_ЛР_1-4.md` рядом с каталогом проекта в архиве. Ссылки на коммиты необходимо отправить через online.mephi.ru после публикации в своём открытом репозитории.

Статус проверки: синтаксис Ruby и структура Git проверены. Rails, PostgreSQL и зависимости недоступны в среде подготовки; запуск сервера, миграций, seed и тестов требуется выполнить локально. `db/schema.rb` будет сформирован Rails после миграций.
