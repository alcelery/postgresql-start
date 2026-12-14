ALTER TABLE items ADD CONSTRAINT items_price_ck CHECK(price >= 0);

ALTER TABLE items ADD CONSTRAINT items_status_ck CHECK(status IN ('active', 'paused', 'retired')) NOT VALID;

UPDATE items
    SET status = 'paused'
    WHERE status = 'unknown' OR status IS NULL OR status NOT IN ('active', 'paused', 'retired');

ALTER TABLE items VALIDATE CONSTRAINT items_status_ck;