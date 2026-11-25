CREATE TABLE PRODUCT(
	Product_ID INT GENERATED ALWAYS AS IDENTITY,
	Name VARCHAR(50),
	Base_Cost FLOAT(2),
	shelf_life_days INT,
	Storage_Temp VARCHAR(20) 
		CONSTRAINT recommended_temp
			CHECK (storage_temp 
				in ('room temperature', 'refridgerate', 'freeze')),

	PRIMARY KEY(Product_ID)
);