# hotel_management — ЛР 2
Вариант 1 (номер 9): система управления проживанием в отеле.
Ruby 3.3.0, Rails 7.1.6, PostgreSQL. Методичка RoR_all_lab.pdf, стр. 2–6.

```bash
bundle install
bin/rails db:create
bin/rails server
```
Открыть http://localhost:3000. Для проверки: `bin/rails test`.
Настройки подключения: `config/database.yml`; переменные DB_HOST, DB_PORT, DB_USER, DB_PASSWORD при необходимости.

ЛР 2 (стр. 13–18): добавлены Slim, PagesController, страницы `/`, `/home`, `/about`, `/contact`, общий layout, частичный шаблон навигации и год в подвале. Контакты демонстрационные.
