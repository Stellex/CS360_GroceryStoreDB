CREATE OR REPLACE FUNCTION validate_displayed_insert()
RETURNS TRIGGER AS $$
DECLARE
	current_total int;
	shelf_max int;
	product_temp VARCHAR(20);
	shelf_temp VARCHAR(20);
BEGIN
	-- SET CURRENT TOTAL --
	SELECT COALESCE(SUM(quantity), 0) INTO current_total
	FROM displayed
	WHERE shelf_id = NEW.shelf_id
		AND(TG_OP = 'INSERT' OR product_id <> NEW.product_id); 
		-- SUM skips the old record if the operation is not 'INSERT' (ex. 'UPDATE') --

	-- SET SHELF MAX --
	SELECT max_capacity INTO shelf_max
	FROM shelf
	where shelf_id = NEW.shelf_id;

	-- GET STORAGE TEMP OF DISPLAYED PRODUCT --
	select storage_temp INTO product_temp
	from product 
	where product_id = NEW.product_id;

		-- GET STORAGE TEMP OF DISPLAYED SHELF --
	select shelf_type INTO shelf_temp
	from shelf 
	where shelf_id = NEW.shelf_id;
	
	IF(current_total + COALESCE(NEW.quantity, 0)) > shelf_max THEN
		RAISE EXCEPTION 'Shelf % capacity exceeded (%): attempted total is %', 
			NEW.shelf_id,
			shelf_max,
			current_total + COALESCE(NEW.quantity, 0);
	END IF;

	IF product_temp != shelf_temp THEN
		RAISE EXCEPTION 'Shelf (%) temp (%) does not match product (%) temp (%)',
			NEW.shelf_id,
			shelf_temp,
			NEW.product_id,
			product_temp;
	END IF;

	RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE TRIGGER check_displayed_insert
BEFORE INSERT OR UPDATE ON Displayed
FOR EACH ROW
EXECUTE FUNCTION check_shelf_capacity();