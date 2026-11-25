-- Used to fix the product table of the AIO_V1 DDL or the individual table DDL --

-- Changes the column "expiration_date" to "shelf_life_days" --
ALTER TABLE product
RENAME COLUMN expiration_date
TO shelf_life_days;

-- Changes column "shelf_life_days" to be of type int from date --
ALTER TABLE product
ALTER COLUMN shelf_life_days
TYPE integer
USING to_char(shelf_life_days, 'YYYYMMDD')::integer;

-- Changes storage_temp to be of type string --
ALTER TABLE product
ALTER COLUMN storage_temp
TYPE VARCHAR(20);

-- Adds a named constraint to storage_temp column --
ALTER TABLE product
ADD CONSTRAINT recommended_temp
CHECK (storage_temp in ('room temperature', 'refridgerate', 'freeze'));