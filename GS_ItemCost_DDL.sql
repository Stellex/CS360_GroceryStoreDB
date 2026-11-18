CREATE TABLE Item_Cost(
	Product_ID INT NOT NULL,
	Set_Cost FLOAT(2),
	Start_Date DATE NOT NULL,
	END_Date DATE NOT NULL,

	PRIMARY KEY(Product_ID, Start_Date),
	FOREIGN KEY(Product_ID)
		REFERENCES Product(Product_ID)
);