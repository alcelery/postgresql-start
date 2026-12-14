SELECT i.sku, i.item_name, i.stock, i.status
    FROM items AS i
    JOIN categories AS c ON i.category_id = c.category_id
    WHERE c.title = 'Расходники' AND i.stock = 0 AND i.status = 'retired';

DELETE FROM items AS i
USING categories AS c
WHERE i.category_id = c.category_id 
    AND c.title = 'Расходники' 
    AND i.stock = 0 
    AND i.status = 'retired'
RETURNING i.sku, i.item_name;