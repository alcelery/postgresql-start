-- CREATE SCHEMA exam17;
-- SET search_path TO exam17, pg_catalog;

-- CREATE TABLE students (
--  student_id integer PRIMARY KEY,
--  full_name text NOT NULL,
--  email text UNIQUE
-- );

-- CREATE TABLE courses (
--  course_id integer PRIMARY KEY,
--  title text NOT NULL,
--  price numeric(10,2) NOT NULL CHECK (price >= 0),
--  is_active boolean NOT NULL DEFAULT true
-- );

-- CREATE TABLE enrollments (
--  enrollment_id integer PRIMARY KEY,
--  student_id integer NOT NULL REFERENCES students(student_id),
--  course_id integer NOT NULL REFERENCES courses(course_id),
--  enrolled_at date NOT NULL,
--  status text NOT NULL CHECK (status IN ('active','cancelled','completed')),
--  fee numeric(10,2) NOT NULL CHECK (fee >= 0),
--  UNIQUE (student_id, course_id)
-- );

-- INSERT INTO students VALUES
--  (1,'Анна','anna@example.test'), (2,'Борис',NULL),
--  (3,'Вера','vera@example.test'), (4,'Глеб',NULL),
--  (5,'Дина','dina@example.test');

-- INSERT INTO courses VALUES
--  (10,'SQL',3000,true), (20,'Python',4000,true),
--  (30,'Web',2500,true), (40,'Архив',1000,false),
--  (50,'Git',2000,true);

-- INSERT INTO enrollments VALUES
--  (101,1,10,'2026-12-01','active',2800),
--  (102,1,20,'2026-12-02','active',4000),
--  (103,2,10,'2026-12-02','active',3000),
--  (104,2,30,'2026-12-03','cancelled',2500),
--  (105,3,20,'2026-12-03','active',3800),
--  (106,3,30,'2026-12-04','active',2500),
--  (107,4,40,'2026-12-04','completed',1000),
--  (108,4,10,'2026-12-05','cancelled',2900);


-- 2. DDL и ограничения

-- CREATE TABLE exam17.payments (
-- 	payment_id integer PRIMARY KEY,
-- 	enrollment_id integer NOT NULL REFERENCES exam17.enrollments(enrollment_id),
-- 	amount numeric(10, 2) NOT NULL CHECK (amount > 0),
-- 	method text NOT NULL DEFAULT 'card' CHECK (method IN ('card','cash'))
-- );

-- ALTER TABLE exam17.courses
-- 	ADD COLUMN  seats integer NOT NULL DEFAULT 20 CHECK (seats > 0);

-- SELECT * FROM exam17.courses;

-- BEGIN;

-- INSERT INTO exam17.payments (payment_id, enrollment_id, amount, method)
-- VALUES (1, 101, -100.00, 'card');
-- -- Ошибкой тут является, что нарушена проверка столбца о количестве
-- -- потому что количество не должно быть меньше 0

-- ROLLBACK;

-- 3. DML и CRUD

-- INSERT INTO exam17.payments (payment_id, enrollment_id, amount, method)
-- VALUES
-- 	(1001, 101, 1000, 'card'), 
-- 	(1002, 105, 2000, 'cash'),
-- 	(1003, 106, 500, 'card')
-- RETURNING payment_id, amount;

-- UPDATE exam17.payments
-- 	SET amount = amount + 500
-- 	WHERE payment_id = 1001;

-- INSERT INTO exam17.payments (payment_id, enrollment_id, amount, method)
-- VALUES (1002, 105, 2300, 'cash')
-- ON CONFLICT (payment_id)
-- DO UPDATE
-- SET amount = EXCLUDED.amount;

-- SELECT * FROM exam17.payments WHERE payment_id = 1003;
-- DELETE FROM exam17.payments WHERE payment_id = 1003;

-- SELECT * FROM exam17.payments
-- ORDER BY payment_id;

-- 4. DQL и NULL
-- -- 4a
-- SELECT course_id, title, price, 
-- 	CASE
-- 		WHEN price >= 3000 THEN 'high'
-- 		ELSE 'standart'
-- 	END AS price_band 
-- FROM exam17.courses 
-- WHERE is_active = true AND price >= 2000 AND price <= 4000;

-- -- 4b
-- SELECT student_id, full_name, COALESCE(email, 'нет') AS contact 
-- FROM exam17.students
-- WHERE email is NULL OR full_name LIKE 'В%'
-- ORDER BY student_id;

-- 5. JOIN и отсутствующие связи
-- SELECT
--     s.student_id,
--     s.full_name,
--     e.enrollment_id,
--     c.title AS course_title,
--     e.status
-- FROM exam17.students s
-- LEFT JOIN exam17.enrollments e ON e.student_id = s.student_id
-- LEFT JOIN exam17.courses c ON c.course_id = e.course_id
-- ORDER BY s.student_id, e.enrollment_id NULLS LAST;

-- 6. Аналитика и GROUP BY
-- -- 6a
-- SELECT
--     c.course_id,
--     c.title,
--     COUNT(e.enrollment_id) AS active_count,
--     COALESCE(SUM(e.fee), 0) AS active_total
-- FROM exam17.courses c
-- LEFT JOIN exam17.enrollments e
--        ON e.course_id = c.course_id AND e.status = 'active'
-- GROUP BY c.course_id, c.title
-- ORDER BY c.course_id;

-- -- 6b
-- SELECT
--     c.course_id,
--     c.title,
--     COUNT(e.enrollment_id) AS active_count
-- FROM exam17.courses c
-- LEFT JOIN exam17.enrollments e
--        ON e.course_id = c.course_id AND e.status = 'active'
-- GROUP BY c.course_id, c.title
-- HAVING COUNT(e.enrollment_id) >= 2
-- ORDER BY c.course_id;

-- 8. TCL и откат
-- SELECT enrollment_id, fee FROM exam17.enrollments
-- WHERE enrollment_id = 101;

-- BEGIN;
-- UPDATE exam17.enrollments
-- 	SET fee = 1.00
-- 	WHERE enrollment_id = 101;
-- SELECT enrollment_id, fee FROM exam17.enrollments
-- WHERE enrollment_id = 101;
-- ROLLBACK;

-- SELECT enrollment_id, fee FROM exam17.enrollments
-- WHERE enrollment_id = 101;
-- -- Значение восстановилосль после конца транзакции, т.к. 
-- -- в транзакции  мы делаем некторые тесты, которые мы можем отменить или принять изменения
-- -- ROLLBACK; уберает эти изменения

-- 9. DCL — роли и привилегии
-- BEGIN;

-- CREATE ROLE exam17_reader NOLOGIN;

-- GRANT USAGE ON SCHEMA exam17 TO exam17_reader;
-- GRANT SELECT ON TABLE exam17.courses TO exam17_reader;

-- SELECT
--     has_schema_privilege('exam17_reader', 'exam17', 'USAGE') AS schema_usage,
--     has_table_privilege('exam17_reader', 'exam17.courses', 'SELECT') AS table_select,
--     has_table_privilege('exam17_reader', 'exam17.courses', 'UPDATE') AS table_update;

-- REVOKE SELECT ON TABLE exam17.courses FROM exam17_reader;

-- SELECT
--     has_table_privilege('exam17_reader', 'exam17.courses', 'SELECT') AS table_select_after_revoke;

-- ROLLBACK;


















