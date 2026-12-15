CREATE TABLE Shelf(
	Shelf_ID INT GENERATED ALWAYS AS IDENTITY,
	Shelf_Type VARCHAR(20)
		CONSTRAINT recommended_temp
				CHECK (Shelf_Type 
					in ('room temperature', 'refridgerate', 'freeze')),
	Max_Capacity INT,

	PRIMARY KEY(Shelf_ID)
);