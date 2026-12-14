ALTER TABLE items ADD COLUMN location text;
ALTER TABLE items ALTER COLUMN location SET DEFAULT 'Склад';

UPDATE items SET location = 'Склад'
WHERE location IS NULL;
ALTER TABLE items ALTER COLUMN location SET NOT NULL;

ALTER TABLE items ADD CONSTRAINT items_sku_uk UNIQUE(sku);