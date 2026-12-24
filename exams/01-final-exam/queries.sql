-- ТЕОРИТИЧЕСКИЙ ВОРОС
-- 1НФ - это требование к таблице, при котором все значения в ячейках атомарные,
-- в таблице нет повторяющихся столбцов и у каждой таблицы есть первичный ключ.

-- Атомарность - это, когда в одной ячейке хранится ровно
-- одно значение, а не список или набор данных.

-- Примером нарушения 1НФ будет, когда у нас в поле contact будет не одно значение.
-- Например только номер телефона или только электронная почта будет соблюдением 1НФ.
-- А если мы в одну ячейку вставим и номер телефона и электронную почту, это будет нарушением 1НФ.

UPDATE sales
SET quantity = quantity + 2
WHERE sale_id = 101
RETURNING sale_id, quantity;

SELECT s.sale_id, c.name, p.title, (s.quantity * s.unit_price) AS amount 
FROM exam.sales s
JOIN exam.customers c ON s.customer_id = c.customer_id
JOIN exam.products p ON s.product_id = p.product_id
WHERE s.quantity >= 2
ORDER BY sale_id;

SELECT c.customer_id, c.name, COALESCE(SUM(s.quantity * s.unit_price), 0) AS total
FROM exam.customers c
LEFT JOIN exam.sales s ON s.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY c.customer_id;