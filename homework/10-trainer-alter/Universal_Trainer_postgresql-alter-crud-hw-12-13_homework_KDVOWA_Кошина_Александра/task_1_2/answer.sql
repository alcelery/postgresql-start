SELECT sku, price_text FROM items WHERE price_text = 'уточнить';

UPDATE items
    SET price_text = '3100.50'
    WHERE sku = 'C303' AND price_text = 'уточнить';

ALTER TABLE items 
    ALTER COLUMN price_text TYPE numeric(10, 2)
    USING price_text::numeric(10, 2);

ALTER TABLE items RENAME COLUMN price_text TO price;
ALTER TABLE items RENAME COLUMN title TO item_name;