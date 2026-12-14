# README: Домашнее задание по SQL (SQL Academy, Задание #109)

## Описание работы
Данное домашнее задание посвящено изучению нормализации баз данных и практике написания SQL-запросов с соединением таблиц (JOIN) на платформе SQL Academy. В рамках работы был изучен теоретический материал по нормализации и решено практическое задание #109 «Страна города Зальцбург».

## Материалы
* **Статья по нормализации:** https://sql-academy.org/ru/blog/database-normalization
* **Практическое задание:** https://sql-academy.org/ru/trainer/tasks/109

## Выполненное задание #109
**Условие:** Выведите название страны (`country_name`), где находится город «Salzburg».

**Использованные таблицы:**
* `Cities` — города (поля: `id`, `name`, `regionid`).
* `Regions` — регионы (поля: `id`, `name`, `countryid`).
* `Countries` — страны (поля: `id`, `name`).

**SQL-запрос:**
```sql
SELECT Countries.name AS country_name
FROM Cities
JOIN Regions ON Cities.regionid = Regions.id
JOIN Countries ON Regions.countryid = Countries.id
WHERE Cities.name = 'Salzburg';
```