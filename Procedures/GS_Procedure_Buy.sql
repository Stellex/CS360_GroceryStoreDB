-- Purchase Procedure --
CREATE OR REPLACE PROCEDURE buy_item(
	buy_user_id int, 
	buy_product_id int, 
	buy_quantity int, 
	buy_day_bought date
)
LANGUAGE plpgsql
AS $$
DECLARE 
	bought_quantity_remaining int := buy_quantity;
	rec RECORD;
BEGIN
	-- Check if passed user exists
	IF NOT EXISTS(SELECT 1 FROM gs_user where user_id = buy_user_id)THEN
		RAISE EXCEPTION 'User % does not exist', buy_user_id;
	END IF;

	-- Check if passed user exists
	IF NOT EXISTS(SELECT 1 FROM product where product_id = buy_product_id)THEN
		RAISE EXCEPTION 'Product % does not exist', buy_product_id;
	END IF;
		
	-- Check Displayed Quantity--
	IF buy_quantity > product_displayed(buy_product_id) THEN
		RAISE EXCEPTION 'Buying too much product (%); only (%) displayed.',
			buy_product_id,
			product_displayed(buy_product_id);
	END IF;

	-- Alter quantity in displayed --
	FOR rec IN
		SELECT shelf_id, quantity
		FROM displayed
		where product_id = buy_product_id
		ORDER BY quantity ASC
		FOR UPDATE
	LOOP
		EXIT WHEN bought_quantity_remaining <= 0;

		-- Customer bought all of the product on a shelf and them some --
		IF rec.quantity <= bought_quantity_remaining THEN
			bought_quantity_remaining := bought_quantity_remaining - req.quantity;

			DELETE FROM displayed
			WHERE shelf_id = rec.shelf_id AND product_id = buy_product_id;

		-- Customer bought some of the product on a shelf but not all --
		ELSE
			UPDATE displayed
			SET quantity = quantity - bought_quantity_remaining
			WHERE shelf_id = rec.shelf_id AND product_id = buy_product_id;

			bought_quantity_remaining := 0;
		END IF;
	END LOOP;

	-- Insert into buying -- 
	INSERT INTO buying
	VALUES(
		buy_user_id, 
		buy_product_id, 
		buy_quantity, 
		buy_day_bought
	);
	COMMIT;
END;
$$;