# Практика 02 Нормализации c 1nf по 3nf и JOIN-запросы

Практическая работа на отработку нормализаций баз данных (1НФ, 2НФ, 3НФ), выполнением запросов с JOIN и сохранением SQL в GitHub. Выполняйте её в порядке, указанном ниже.

1. Открыть [файл](./PostgreSQL_1NF-3NF_Practice.pdf) с заданиями.
2. Откройте и выполните задания в своей учебной базе.
3. Закинуть итоговый файл с запросами.
4. Отправьте SQL-скрипт, отчёт и учебные данные при их использовании в свой репозиторий.

Команда запуска из корня репозитория при настроенном psql:

```bash
psql -h localhost -U YOUR_USER -d YOUR_DATABASE -f practice/01-first-sql/main.sql
```

Замените `YOUR_USER` и `YOUR_DATABASE` своими параметрами.
В pgAdmin 4 используйте Query Tool и кнопку **Execute**.
psql -h localhost -U YOUR_USER -d YOUR_DATABASE -f practice/02-normalization/main.sql