-- -- Блок 1. DQL

-- -- 1.1. Фильтрация товаров
-- SELECT product_id, title, list_price
-- FROM p18_practice.products
-- WHERE category = 'Аксессуары' AND list_price BETWEEN 1000 AND 3000;

-- -- 1.2. Поиск по имени и городу
-- SELECT customer_id, name, city
-- FROM p18_practice.customers
-- WHERE city IN ('Москва', 'Санкт-Петербург') AND name ILIKE '%а%'
-- ORDER BY customer_id;

-- -- 1.3. Отсутствующие контакты
-- SELECT customer_id, name, 'Не указан' AS email_display
-- FROM p18_practice.customers
-- WHERE email is NULL;

-- -- 1.4. Классификация цены
-- SELECT product_id, title,
-- 	CASE
-- 		WHEN list_price >= 15000 THEN 'Дорогой'
-- 		WHEN list_price >= 3000 THEN 'Средний'
-- 		ELSE 'Бюджетный'
-- 	END AS price_group
-- FROM p18_practice.products;

-- -- 1.5. Вторая страница каталога
-- SELECT product_id, title, list_price
-- FROM p18_practice.products
-- ORDER BY list_price DESC, product_id ASC
-- LIMIT 2 OFFSET 2;

-- -- Блок 2. Агрегаты

-- -- 2.1. Общая статистика заказов
-- SELECT 
--     COUNT(*) AS order_count,
--     COUNT(DISTINCT customer_id) AS customer_count,
--     MIN(order_date) AS first_order,
--     MAX(order_date) AS last_order
-- FROM p18_practice.orders;

-- -- 2.2. Выручка по оплаченным заказам
-- SELECT 
--     o.order_id,
--     SUM(oi.quantity * oi.sale_price) AS revenue
-- FROM p18_practice.orders o
-- JOIN p18_practice.order_items oi ON o.order_id = oi.order_id
-- WHERE o.status = 'paid'
-- GROUP BY o.order_id
-- ORDER BY o.order_id;

-- -- 2.3. Активные покупатели
-- SELECT 
--     c.customer_id,
--     c.name,
--     COUNT(o.order_id) AS paid_count
-- FROM p18_practice.customers c
-- JOIN p18_practice.orders o ON c.customer_id = o.customer_id
-- WHERE o.status = 'paid'
-- GROUP BY c.customer_id, c.name
-- HAVING COUNT(o.order_id) >= 2
-- ORDER BY c.customer_id;

-- -- 2.4. Товары, включая непроданные
-- SELECT 
--     p.product_id,
--     p.title,
--     SUM(CASE WHEN o.status = 'paid' THEN oi.quantity ELSE 0 END) AS units_sold,
--     SUM(CASE WHEN o.status = 'paid' THEN oi.quantity * oi.sale_price ELSE 0 END) AS revenue
-- FROM p18_practice.products p
-- LEFT JOIN p18_practice.order_items oi ON p.product_id = oi.product_id
-- LEFT JOIN p18_practice.orders o ON oi.order_id = o.order_id
-- GROUP BY p.product_id, p.title
-- ORDER BY p.product_id;

-- -- Блок 3. DCL

-- -- 3.1. Роли и минимальные привилегии
-- CREATE ROLE p18_analyst NOLOGIN;
-- CREATE ROLE p18_manager NOLOGIN;

-- GRANT USAGE ON SCHEMA p18_practice TO p18_analyst, p18_manager;

-- GRANT SELECT ON ALL TABLES IN SCHEMA p18_practice TO p18_analyst;
-- GRANT SELECT ON ALL TABLES IN SCHEMA p18_practice TO p18_manager;
-- GRANT INSERT, UPDATE ON TABLE p18_practice.orders, p18_practice.order_items TO p18_manager;

-- -- 3.2. Проверка прав доступа
-- BEGIN;
-- SET LOCAL ROLE p18_analyst;
-- SELECT * FROM p18_practice.orders LIMIT 5;
-- ROLLBACK;

-- BEGIN;
-- SET LOCAL ROLE p18_analyst;
-- UPDATE p18_practice.orders 
-- SET status = status 
-- WHERE order_id = (SELECT MIN(order_id) FROM p18_practice.orders);
-- -- Пишет, что нет доступа
--ROLLBACK;

-- BEGIN;
-- SET LOCAL ROLE p18_manager;
-- UPDATE p18_practice.orders 
-- SET status = status 
-- WHERE order_id = (SELECT MIN(order_id) FROM p18_practice.orders);
-- ROLLBACK;

-- BEGIN;
-- SET LOCAL ROLE p18_manager;
-- UPDATE p18_practice.products 
-- SET title = title 
-- WHERE product_id = (SELECT MIN(product_id) FROM p18_practice.products);
-- -- Пишет, что нет доступа
-- ROLLBACK;

-- SELECT 
--     has_table_privilege('p18_analyst', 'p18_practice.orders', 'SELECT') AS can_select_orders,
--     has_table_privilege('p18_analyst', 'p18_practice.orders', 'UPDATE') AS can_update_orders,
--     has_table_privilege('p18_analyst', 'p18_practice.products', 'UPDATE') AS can_update_products,
--     has_table_privilege('p18_analyst', 'p18_practice.order_items', 'INSERT') AS can_insert_order_items;

-- SELECT 
--     has_table_privilege('p18_manager', 'p18_practice.orders', 'SELECT') AS can_select_orders,
--     has_table_privilege('p18_manager', 'p18_practice.orders', 'UPDATE') AS can_update_orders,
--     has_table_privilege('p18_manager', 'p18_practice.products', 'UPDATE') AS can_update_products,
--     has_table_privilege('p18_manager', 'p18_practice.order_items', 'INSERT') AS can_insert_order_items;

-- -- 3.3. Отзыв права
-- REVOKE UPDATE ON TABLE p18_practice.orders FROM p18_manager;
-- SELECT 
--     has_table_privilege('p18_manager', 'p18_practice.orders', 'SELECT') AS can_read,
--     has_table_privilege('p18_manager', 'p18_practice.orders', 'INSERT') AS can_insert,
--     has_table_privilege('p18_manager', 'p18_practice.orders', 'UPDATE') AS can_update,
--     has_table_privilege('p18_manager', 'p18_practice.orders', 'DELETE') AS can_delete;



















