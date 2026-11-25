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
CREATE TABLE Shelf(
	Shelf_ID INT GENERATED ALWAYS AS IDENTITY,
	Shelf_Type VARCHAR(20),
	Max_Capacity INT,

	PRIMARY KEY(Shelf_ID)
);
CREATE TABLE Isles(
	Isle_ID INT GENERATED ALWAYS AS IDENTITY,
	Category VARCHAR(20),

	PRIMARY KEY(Isle_ID)
);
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
CREATE TABLE Item_Cost(
	Product_ID INT NOT NULL,
	Set_Cost FLOAT(2),
	Start_Date DATE NOT NULL,
	END_Date DATE NOT NULL,

	PRIMARY KEY(Product_ID, Start_Date),
	FOREIGN KEY(Product_ID)
		REFERENCES Product(Product_ID)
);
CREATE TABLE Item_Shelf(
	Isle_ID INT NOT NULL,
	Shelf_ID INT NOT NULL,

	PRIMARY KEY(Isle_ID, Shelf_ID),
	FOREIGN KEY(Isle_ID)
		REFERENCES Isles(Isle_ID),
	FOREIGN KEY(Shelf_ID)
		REFERENCES Shelf(Shelf_ID)
);
CREATE TABLE GS_User (
	user_id INTEGER GENERATED ALWAYS AS IDENTITY,
	user_name VarChar(20),

	PRIMARY KEY (user_id)
);
CREATE TABLE Buying(
  User_ID INT NOT NULL,
  Product_ID INT NOT NULL,
  Quantity INT NOT NULL,

PRIMARY KEY (User_ID, Product_ID),
FOREIGN KEY (User_ID)
  REFERENCES GS_User (User_ID)
  ON DELETE CASCADE,
FOREIGN KEY (Product_ID)
  REFERENCES Product (Product_ID)
  ON DELETE CASCADE
);
