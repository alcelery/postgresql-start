-- CREATE SCHEMA IF NOT EXISTS p11_service;

-- CREATE TABLE p11_service.tickets (
-- 	ticket_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
-- 	ticket_code varchar(20) NOT NULL UNIQUE,
-- 	description text NOT NULL,
-- 	estimated_cost numeric(10, 2) NOT NULL CHECK (estimated_cost >= 0),
-- 	priority smallint NOT NULL CHECK (priority >= 1 AND priority <= 3),
-- 	is_closed boolean NOT NULL DEFAULT false,
-- 	opened_on date NOT NULL DEFAULT CURRENT_DATE,
-- 	appointment_at timestamp NULL,
-- 	metadata jsonb NOT NULL DEFAULT '{}'::json
-- );

-- INSERT INTO p11_service.tickets
-- 	(ticket_code, description, estimated_cost, priority, opened_on, appointment_at, metadata)
-- VALUES
-- 	('T-01', 'Диагностика', 1500.50, 2, '2026-12-01', '2026-12-05 15:00', '{"channel" : "web"}'::jsonb),
-- 	('T-02', 'Замена кабеля', 600.00, 1, '2026-12-02', NULL, '{"channel" : "desk"}'::jsonb),
-- 	('T-03', 'Настройка ПО', 2200.00, 3, '2026-12-03', '2026-12-06 11:00', '{"channel" : "web"}'::jsonb);

-- SELECT ticket_code, estimated_cost, is_closed, metadata ->> 'channel' AS channel 
-- FROM p11_service.tickets ORDER BY ticket_code;

-- SELECT column_name, data_type 
-- FROM information_schema.columns
-- WHERE table_schema = 'p11_service' AND table_name = 'tickets';

-- BEGIN;
-- SET LOCAL search_path TO p11_service, p11_catalog;
-- SELECT * FROM tickets;
-- SELECT * FROM products;
-- ROLLBACK;

-- SHOW search_path;


-- INSERT INTO p11_service.tickets
-- 	(ticket_code, description, estimated_cost, priority, opened_on, appointment_at, metadata)
-- VALUES
-- 	('T-0X', 'Проверка', 100000000.00, 2, '2026-12-01', '2026-12-05 15:00', '{"channel" : "web"}'::jsonb);
-- Тут он выдает ошибку о переполнении типа данных numeric. Ошибка тут в estimated_cost и то, что 100000000.00 превышает поставленные нами ограничения

-- INSERT INTO p11_service.tickets
-- 	(ticket_code, description, estimated_cost, priority, opened_on, appointment_at, metadata)
-- VALUES
-- 	('T-0X', 'Проверка', 6767.67, 4, '2026-12-01', '2026-12-05 15:00', '{"channel" : "web"}'::jsonb);
-- Тут выдает ошибку о нарушении проверки "tickets_priority_check". Тут ошибка в priority, а именно в том, что мы выставляли что приоритет может быть от 1 до 3



























