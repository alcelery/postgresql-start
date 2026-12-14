-- ДЗ к паре 6. Подготовка выполняется один раз в учебной базе.
-- При повторном подключении выполните только SET search_path.

--CREATE SCHEMA hw06;
SET search_path TO hw06;

-- CREATE TABLE raw_deliveries (
--     delivery_id integer PRIMARY KEY,
--     delivery_date date NOT NULL,
--     supplier_id integer NOT NULL,
--     supplier_name text NOT NULL,
--     supplier_phone text,
--     items text NOT NULL
-- );

-- CREATE TABLE delivery_lines_1nf (
--     delivery_id integer NOT NULL,
--     delivery_date date NOT NULL,
--     supplier_id integer NOT NULL,
--     supplier_name text NOT NULL,
--     supplier_phone text,
--     product_id integer NOT NULL,
--     product_title text NOT NULL,
--     quantity integer NOT NULL CHECK (quantity > 0),
--     unit_price numeric(10, 2) NOT NULL CHECK (unit_price >= 0),
--     PRIMARY KEY (delivery_id, product_id)
-- );

-- -- Формат позиции: product_id|product_title|quantity|unit_price
-- -- Разделитель позиций: ;
-- -- Имена и контакты вымышлены.
-- INSERT INTO raw_deliveries
--     (delivery_id, delivery_date, supplier_id,
--      supplier_name, supplier_phone, items)
-- VALUES
--     (5001, '2026-11-16', 1, 'Север', '70000000001',
--      '201|Тетрадь|10|45.50;202|Ручка|20|30.00'),
--     (5002, '2026-11-17', 2, 'Вектор', '70000000002',
--      '201|Тетрадь|5|44.00;203|Папка|8|120.00'),
--     (5003, '2026-11-18', 1, 'Север', '70000000001',
--      '202|Ручка|12|29.50');

-- SELECT * FROM raw_deliveries ORDER BY delivery_id;
-- SELECT * FROM delivery_lines_1nf;

-- Далее самостоятельно напишите перенос INSERT INTO ... SELECT.
-- Используйте string_to_table, split_part, CROSS JOIN LATERAL.
-- Команды и проверки сохраните в hw06.sql.




-- -- Вот мои запросы:

-- -- Заполнение таблицы.
-- INSERT INTO delivery_lines_1nf (
--     delivery_id, 
--     delivery_date, 
--     supplier_id, 
--     supplier_name, 
--     supplier_phone, 
--     product_id, 
--     product_title, 
--     quantity, 
--     unit_price
-- )
-- SELECT 
--     r.delivery_id,
--     r.delivery_date,
--     r.supplier_id,
--     r.supplier_name,
--     r.supplier_phone,
--     CAST(split_part(item_str, '|', 1) AS integer) AS product_id,
--     split_part(item_str, '|', 2) AS product_title,
--     CAST(split_part(item_str, '|', 3) AS integer) AS quantity,
--     CAST(split_part(item_str, '|', 4) AS numeric(10, 2)) AS unit_price
-- FROM raw_deliveries r
-- CROSS JOIN LATERAL string_to_table(r.items, ';') AS item_str;


-- -- Сортировка по delivery_id, затем product_id
-- SELECT delivery_id, product_id, product_title, quantity, unit_price
-- FROM delivery_lines_1nf
-- ORDER BY delivery_id, product_id;


-- -- Все поступления товара 201
-- SELECT delivery_id, quantity, unit_price
-- FROM delivery_lines_1nf
-- WHERE product_id = 201
-- ORDER BY delivery_id;

-- Ответы на вопросы.
-- Что описывает одна целевая строка?
-- Одна строка в delivery_lines_1nf описывает товар в рамках одной поставки

-- Почему ключ состоит из двух полей?
-- Ключ состоит из (delivery_id, product_id), потому что в одном поступлении 
-- может быть несколько разных товаров, и один товар (product_id) может 
-- встречаться в разных поставках (delivery_id). Только их комбинация будет уникальна

-- Какое действие в скрипте разворачивает список позиций?
-- Список позиций разворачивает функция string_to_table(r.items, ';') в связке с CROSS JOIN LATERAL.

























