BEGIN;
SELECT count(*) AS incoming_count FROM incoming;
TRUNCATE TABLE incoming;
SELECT count(*) AS incoming_count FROM incoming;
COMMIT;