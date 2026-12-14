SELECT i.sku, i.price, i.price * 1.1 AS future_price
FROM items i JOIN categories c ON i.category_id=c.category_id
WHERE c.title='Инструменты';

UPDATE items AS i
SET price = ROUND(i.price * 1.1, 2)::numeric(10, 2)
FROM categories AS c
WHERE i.category_id = c.category_id AND c.title = 'Инструменты'
RETURNING i.sku, i.price;