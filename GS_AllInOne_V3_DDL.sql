-- == CREATE TABLES == --

	-- Overwrite existing tables -- NATHANIEL
DROP TABLE IF EXISTS Product CASCADE;
DROP TABLE IF EXISTS Shelf CASCADE;
DROP TABLE IF EXISTS Aisles CASCADE;
DROP TABLE IF EXISTS GS_User CASCADE;

DROP TABLE IF EXISTS Displayed CASCADE;
DROP TABLE IF EXISTS Stored CASCADE;
DROP TABLE IF EXISTS Item_Cost CASCADE;
DROP TABLE IF EXISTS Aisle_Shelf CASCADE; 
DROP TABLE IF EXISTS Buying CASCADE;

-- == INDEPENDENT TABLES == -- IAN
	-- Create Product table --
CREATE TABLE Product(
	Product_ID INT GENERATED ALWAYS AS IDENTITY,
	Name VARCHAR(50),
	Base_Cost FLOAT(2),
	Storage_Temp VARCHAR(20) 
		CONSTRAINT recommended_temp
			CHECK (storage_temp 
				in ('room temperature', 'refridgerate', 'freeze')),

	PRIMARY KEY(Product_ID)
);

	-- CREATE INDEX #1 --
CREATE INDEX idx_product_id ON Product (product_id);

	-- Create Shelf table --
CREATE TABLE Shelf(
	Shelf_ID INT GENERATED ALWAYS AS IDENTITY,
	Shelf_Type VARCHAR(20)
		CONSTRAINT recommended_temp
				CHECK (Shelf_Type 
					in ('room temperature', 'refridgerate', 'freeze')),
	Max_Capacity INT,

	PRIMARY KEY(Shelf_ID)
);

	-- Create Aisles table --
CREATE TABLE Aisles(
	Aisle_ID INT GENERATED ALWAYS AS IDENTITY,
	Category VARCHAR(20),

	PRIMARY KEY(Aisle_ID)
);

	-- Create GS_User table --
CREATE TABLE GS_User (
	user_id INTEGER GENERATED ALWAYS AS IDENTITY,
	user_name VarChar(20),

	PRIMARY KEY (user_id)
);

-- == RELATIONSHIP TABLES == -- ADEN
	-- Create Displayed table --
CREATE TABLE Displayed(
	Product_ID INT NOT NULL,
	Shelf_ID INT NOT NULL,
	Quantity INT,

	PRIMARY KEY(Product_ID, Shelf_ID),
	FOREIGN KEY(Product_ID)
		REFERENCES Product(Product_ID),
	FOREIGN KEY(Shelf_ID)
		REFERENCES Shelf(Shelf_ID)
);

	-- CREATE INDEX #2 --
CREATE INDEX idx_displayed ON Displayed (product_id, shelf_id);

	-- Create Stored table --
CREATE TABLE Stored(
	Product_ID INT NOT NULL,
	Shelf_ID INT NOT NULL,
	Quantity INT,

	PRIMARY KEY(Product_ID, Shelf_ID),
	FOREIGN KEY(Product_ID)
		REFERENCES Product(Product_ID),
	FOREIGN KEY(Shelf_ID)
		REFERENCES Shelf(Shelf_ID)
);

	-- Create Item_Cost table --
CREATE TABLE Item_Cost(
	Product_ID INT NOT NULL,
	Set_Cost FLOAT(2),
	Start_Date DATE NOT NULL,
	END_Date DATE NOT NULL,

	PRIMARY KEY(Product_ID, Start_Date),
	FOREIGN KEY(Product_ID)
		REFERENCES Product(Product_ID)
);


	-- Create Aisle_Shelf table --
CREATE TABLE Aisle_Shelf(
	Aisle_ID INT NOT NULL,
	Shelf_ID INT NOT NULL,

	PRIMARY KEY(Aisle_ID, Shelf_ID),
	FOREIGN KEY(Aisle_ID)
		REFERENCES Aisles(Aisle_ID),
	FOREIGN KEY(Shelf_ID)
		REFERENCES Shelf(Shelf_ID)
);

	-- Create Buying table --
CREATE TABLE Buying(
  User_ID INT NOT NULL,
  Product_ID INT NOT NULL,
  Quantity INT NOT NULL,
  Day_Bought DATE NOT NULL,

PRIMARY KEY (User_ID, Product_ID, Day_Bought),
FOREIGN KEY (User_ID)
  REFERENCES GS_User (User_ID)
  ON DELETE CASCADE,
FOREIGN KEY (Product_ID)
  REFERENCES Product (Product_ID)
  ON DELETE CASCADE
);

-- == TRIGGERS == -- NATHANIEL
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

	-- CANCEL OPERATION IF SHELF IS OVERLOADED --
	IF(current_total + COALESCE(NEW.quantity, 0)) > shelf_max THEN
		RAISE EXCEPTION 'Shelf % capacity exceeded (%): attempted total is %', 
			NEW.shelf_id,
			shelf_max,
			current_total + COALESCE(NEW.quantity, 0);
	END IF;

	-- CANCEL OPERATION IF SHELF TEMP DOES NOT MATCH ITEM STORAGE TEMP --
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

-- == VIEWS == -- SKIP THIS (Reviewed in example queries)
	-- Get all displayed goods and info --
CREATE VIEW gs_overview AS
	select d.shelf_id, d.quantity, p.*, a.* 
	from displayed d
	join product p
		on d.product_id = p.product_id
	left join aisle_shelf s
		on d.shelf_id = s.shelf_id
	left join aisles a
		on s.aisle_id = a.aisle_id
	order by p.product_id;

	-- Get all purchase records --
CREATE OR REPLACE VIEW all_bought AS
	select u.*, p.*, b.quantity, b.day_bought
	from gs_user u
	left join buying b
		on u.user_id = b.user_id
	left join product p
		on b.product_id = p.product_id;

	-- Get all visits with both prices --
CREATE OR REPLACE VIEW all_visits as(
	with total_base as(
		select 
			user_name, 
			day_bought, 
			SUM(base_cost) as total_base 
		from all_bought
		group by user_name, day_bought
	),
	total_final as(
		select 
			a.user_name, 
			a.day_bought, 
			SUM(COALESCE(i.set_cost, a.base_cost))::NUMERIC(10,2) as total_final
		from all_bought a
		left join item_cost i
			on i.product_id = a.product_id
			and a.day_bought BETWEEN i.start_date AND i.end_date
		group by user_name, day_bought
	)
	select a.user_name, a.day_bought, b.total_base, f.total_final
	from all_bought a
	join total_base b
		on a.user_name = b.user_name AND a.day_bought = b.day_bought
	join total_final f
		on a.user_name = f.user_name AND a.day_bought = f.day_bought
	group by a.user_name, a.day_bought, b.total_base, f.total_final
);

-- == PROCEDURES == -- ADEN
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
			bought_quantity_remaining := bought_quantity_remaining - rec.quantity;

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
END;
$$;

-- == FUNCTIONS == -- IAN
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