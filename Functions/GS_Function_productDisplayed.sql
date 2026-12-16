-- Function to return total amount of displayed product --
CREATE OR REPLACE FUNCTION product_displayed(prod_id int)
RETURNS int
LANGUAGE plpgsql
AS $$
DECLARE
	total int;
BEGIN
	total = (select SUM(quantity) 
	from displayed d
	where d.product_id = prod_id);
	RETURN total;
END;
$$;