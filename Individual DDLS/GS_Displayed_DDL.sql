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