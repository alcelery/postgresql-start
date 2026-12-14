INSERT INTO items (sku,item_name,category_id,price,stock)
VALUES
    ('B202', 'Свёрла', 2, 999.00, 99),
    ('N103', 'Шестигранник', 3, 220.00, 5)
ON CONFLICT (sku) DO NOTHING
RETURNING sku,stock;