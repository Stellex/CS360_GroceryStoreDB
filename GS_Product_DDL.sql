CREATE TABLE PRODUCT(
	Product_ID INT GENERATED ALWAYS AS IDENTITY,
	Name VARCHAR(50),
	Base_Cost FLOAT(2),
	Expiration_Date DATE,
	Storage_Temp Int,

	PRIMARY KEY(Product_ID)
);