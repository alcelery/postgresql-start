# Пробный зачёт по PostgreSQL (ОП.08)

**Дата:** 17 декабря 2026 г.  
**Время:** 90 минут  
**Баллы:** 100  
**СУБД:** PostgreSQL (pgAdmin 4)  
**Предметная область:** Учебный центр

> **Подготовка (5 минут).** Откройте Query Tool, запустите исходник один раз в чистой БД. Схема `exam17` должна принадлежать вам. При повторном подключении выполните `SET search_path TO exam17, pg_catalog;`.

---

## Исходная схема и данные

~~~sql
CREATE SCHEMA exam17;
SET search_path TO exam17, pg_catalog;

CREATE TABLE students (
    student_id integer PRIMARY KEY,
    full_name text NOT NULL,
    email text UNIQUE
);

CREATE TABLE courses (
    course_id integer PRIMARY KEY,
    title text NOT NULL,
    price numeric(10,2) NOT NULL CHECK (price >= 0),
    is_active boolean NOT NULL DEFAULT true
);

CREATE TABLE enrollments (
    enrollment_id integer PRIMARY KEY,
    student_id integer NOT NULL REFERENCES students(student_id),
    course_id integer NOT NULL REFERENCES courses(course_id),
    enrolled_at date NOT NULL,
    status text NOT NULL CHECK (status IN ('active','cancelled','completed')),
    fee numeric(10,2) NOT NULL CHECK (fee >= 0),
    UNIQUE (student_id, course_id)
);
~~~

**Контроль после загрузки:** 5 студентов, 5 курсов, 8 записей.  
**Самопроверка:** сумма `fee` активных записей = **16 100.00**, запись 101 после отказа сохраняет `fee = 2800.00`.

---

## Задание 1. Проектирование и нормализация

**Исходное отношение:**  
`R(student_id, full_name, email, course_id, title, price, enrolled_at, status, fee)`

**Кандидатный ключ:** `(student_id, course_id)`

**Функциональные зависимости:**
* `student_id → full_name, email`
* `course_id → title, price`
* `(student_id, course_id) → enrolled_at, status, fee`

**Аномалия обновления:** при изменении email студента нужно обновлять все его строки, иначе данные станут противоречивыми.

**Нормальная форма исходного отношения:** 1НФ, но есть частичные зависимости → не 2НФ.

**Разложение до ЗНФ:**

1. `students(student_id PK, full_name, email)`
2. `courses(course_id PK, title, price, is_active)`
3. `enrollments(enrollment_id PK, student_id FK, course_id FK, enrolled_at, status, fee, UNIQUE(student_id, course_id))`

**Почему `fee` в записи, а `price` в справочнике:**  
`price` — текущая цена курса, а `fee` — согласованная стоимость конкретной записи.

**Связи:** `students 1:N enrollments`, `courses 1:N enrollments`.

---

## Задание 2. DDL и ограничения

~~~sql
CREATE TABLE payments (
    payment_id integer PRIMARY KEY,
    enrollment_id integer NOT NULL REFERENCES enrollments(enrollment_id),
    amount numeric(10,2) NOT NULL CHECK (amount > 0),
    method text NOT NULL DEFAULT 'card' CHECK (method IN ('card','cash'))
);

ALTER TABLE courses
ADD COLUMN seats integer NOT NULL DEFAULT 20 CHECK (seats > 0);

SELECT course_id, title, seats FROM courses ORDER BY course_id;

BEGIN;
INSERT INTO payments (payment_id, enrollment_id, amount, method)
VALUES (1, 101, -100.00, 'card');
ROLLBACK;
~~~

**Причина отказа:** значение `amount = -100` нарушает ограничение `CHECK (amount > 0)`.

---

## Задание 3. DML и CRUD

~~~sql
INSERT INTO payments (payment_id, enrollment_id, amount, method)
VALUES
    (1001, 101, 1000, 'card'),
    (1002, 105, 2000, 'cash'),
    (1003, 106, 500, 'card')
RETURNING payment_id, amount;

UPDATE payments
SET amount = amount + 500
WHERE payment_id = 1001;

INSERT INTO payments (payment_id, enrollment_id, amount, method)
VALUES (1002, 105, 2300, 'cash')
ON CONFLICT (payment_id)
DO UPDATE SET amount = EXCLUDED.amount;

SELECT * FROM payments WHERE payment_id = 1003;
DELETE FROM payments WHERE payment_id = 1003;

SELECT * FROM payments ORDER BY payment_id;
~~~

---

## Задание 4. DQL и NULL

**4a.**
~~~sql
SELECT course_id, title, price,
       CASE WHEN price >= 3000 THEN 'high' ELSE 'standard' END AS price_band
FROM courses
WHERE is_active = true AND price BETWEEN 2000 AND 4000
ORDER BY price DESC, course_id ASC;
~~~

**4b.**
~~~sql
SELECT student_id, full_name, COALESCE(email, 'нет') AS contact
FROM students
WHERE email IS NULL OR full_name LIKE 'В%'
ORDER BY student_id;
~~~

---

## Задание 5. JOIN и отсутствующие связи

~~~sql
SELECT s.student_id, s.full_name,
       e.enrollment_id,
       c.title AS course_title,
       e.status
FROM students s
LEFT JOIN enrollments e ON e.student_id = s.student_id
LEFT JOIN courses c ON c.course_id = e.course_id
ORDER BY s.student_id, e.enrollment_id NULLS LAST;
~~~
Ожидается **9 строк**.

---

## Задание 6. Аналитика и GROUP BY

**6a.**
~~~sql
SELECT c.course_id, c.title,
       COUNT(e.enrollment_id) AS active_count,
       COALESCE(SUM(e.fee), 0) AS active_total
FROM courses c
LEFT JOIN enrollments e
       ON e.course_id = c.course_id AND e.status = 'active'
GROUP BY c.course_id, c.title
ORDER BY c.course_id;
~~~

**6b.**
~~~sql
SELECT c.course_id, c.title,
       COUNT(e.enrollment_id) AS active_count
FROM courses c
LEFT JOIN enrollments e
       ON e.course_id = c.course_id AND e.status = 'active'
GROUP BY c.course_id, c.title
HAVING COUNT(e.enrollment_id) >= 2
ORDER BY c.course_id;
~~~

---

## Задание 7. Продвинутый SQL

**7a.**
~~~sql
CREATE VIEW student_active_totals AS
WITH active_totals AS (
    SELECT student_id, SUM(fee) AS total_fee
    FROM enrollments
    WHERE status = 'active'
    GROUP BY student_id
)
SELECT s.student_id, s.full_name, a.total_fee
FROM active_totals a
INNER JOIN students s ON s.student_id = a.student_id;

SELECT * FROM student_active_totals ORDER BY student_id;
~~~

**7b.**
~~~sql
SELECT student_id, full_name, total_fee
FROM student_active_totals
WHERE total_fee > (SELECT AVG(total_fee) FROM student_active_totals)
ORDER BY total_fee DESC, student_id ASC;
~~~

---

## Задание 8. TCL и откат

~~~sql
SELECT enrollment_id, fee FROM enrollments WHERE enrollment_id = 101;

BEGIN;
UPDATE enrollments SET fee = 1.00 WHERE enrollment_id = 101;
SELECT enrollment_id, fee FROM enrollments WHERE enrollment_id = 101;
ROLLBACK;

SELECT enrollment_id, fee FROM enrollments WHERE enrollment_id = 101;
~~~
**Пояснение:** `ROLLBACK` отменяет все изменения транзакции, поэтому значение `fee` возвращается к исходному `2800.00`.

---

## Задание 9. DCL — роли и привилегии

~~~sql
BEGIN;

CREATE ROLE exam17_reader NOLOGIN;

GRANT USAGE ON SCHEMA exam17 TO exam17_reader;
GRANT SELECT ON TABLE exam17.courses TO exam17_reader;

SELECT
    has_schema_privilege('exam17_reader', 'exam17', 'USAGE') AS schema_usage,
    has_table_privilege('exam17_reader', 'exam17.courses', 'SELECT') AS table_select,
    has_table_privilege('exam17_reader', 'exam17.courses', 'UPDATE') AS table_update;

REVOKE SELECT ON TABLE exam17.courses FROM exam17_reader;

SELECT
    has_table_privilege('exam17_reader', 'exam17.courses', 'SELECT') AS table_select_after_revoke;

ROLLBACK;
~~~
**Ожидаемые результаты:** `true, true, false` до `REVOKE`; после `REVOKE` — `false`.

---

## Сдача и самопроверка

* `payments` — 2 строки;
* 5 студентов, 5 курсов, 8 записей сохранены;
* сумма `fee` активных записей = `16 100.00`;
* запись 101 после отказа имеет `fee = 2800.00`.