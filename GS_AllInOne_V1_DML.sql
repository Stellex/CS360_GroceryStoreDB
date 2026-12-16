TRUNCATE PRODUCT CASCADE;
ALTER TABLE PRODUCT ALTER COLUMN product_id RESTART WITH 1;

TRUNCATE SHELF CASCADE;
ALTER TABLE SHELF ALTER COLUMN shelf_id RESTART WITH 1;

TRUNCATE AISLES CASCADE;
ALTER TABLE AISLES ALTER COLUMN aisle_id RESTART WITH 1;

TRUNCATE GS_USER CASCADE;
ALTER TABLE GS_USER ALTER COLUMN user_id RESTART WITH 1;

TRUNCATE DISPLAYED CASCADE;
TRUNCATE STORED CASCADE;
TRUNCATE ITEM_COST CASCADE;
TRUNCATE BUYING CASCADE;

Insert into product (name, base_cost, storage_temp)
Values 
	('Milk Gallon', 		4.89,		'refridgerate'),
	('Milk Half-Gallon', 	2.79,		'refridgerate'),
	('Milk Quart',			1.49,		'refridgerate'),
	('Coffee Tub',			21.99,	'room temperature'),
	('Coffee Bag',			11.99,	'room temperature'),
	('Banana',				0.19,		'room temperature'),
	('Strawberry Pack',		7.99,		'refridgerate'),
	('Blueberry Pack',		8.99,		'refridgerate'),
	('Bacon',			 	6.99,		'refridgerate'),
	('Chicken Tenders',		9.99,	'freeze'),
	('Breakfast Burritos',	12.99,		'freeze'),
	('Orange Juice',		2.99,		'refridgerate'),
	('Coffee Creamer',		6.99,		'refridgerate'),
	('Chicken Breasts',		14.99,		'refridgerate'),
	('Steak',			 	21.99,		'refridgerate'),
	('Pork Chops',			17.99,		'refridgerate'),
	('Chips',				4.99,		'room temperature');

INSERT INTO Shelf (Shelf_Type, Max_Capacity)
VALUES
	('refridgerate', 50),
	('room temperature', 70),
	('room temperature', 20),
	('refridgerate', 30),
	('refridgerate', 50),
	('freeze', 30),
	('freeze', 30),
	('refridgerate', 20),
	('refridgerate', 50),
	-- Warehouse Shelves --
	('room temperature', 200),
	('refridgerate', 200),
	('freeze', 200),
	-- Unassigned Shelf --
	('room temperature', 20),
	-- Bonus Shelf --
	('refridgerate', 20);

INSERT INTO Aisles (Category)
VALUES
	('Drinks'),
	('Frozen'),
	('Fruits'),
	('Meat'),
	('Breakfast'),
	('Dairy'),
	('Snacks'),
	('Warehouse');

insert into GS_User (user_name)
Values
	('Jimmothy Smith'),
	('Amanda Perkins'),
	('Gregorio Yamaha'),
	('Trevor Baskins'),
	('Richard Cooper'),
	('Jimmy DeSanta');

INSERT INTO displayed
VALUES
	(1, 1, 11),
	(2, 1, 13),
	(3, 1, 18),
	(4, 2, 15),
	(5, 2, 40),
	(6, 3, 15),
	(7, 4, 13),
	(8, 4, 12),
	(9, 5, 13),
	(10, 6, 10),
	(11, 7, 24),
	(12, 8, 9),
	(13, 9, 10),
	(14, 5, 12),
	(15, 5, 7),
	(16, 5, 10),
	(17, 13, 5),
	(15, 14, 10);

INSERT INTO stored
VALUES
	(1, 11, 10),
	(2, 11, 15),
	(3, 11, 30),
	(4, 10, 25),
	(5, 10, 50),
	(6, 10, 20),
	(8, 11, 9),
	(9, 11, 12),
	(10, 12, 7),
	(11, 12, 23),
	(12, 11, 11),
	(14, 11, 3),
	(15, 11, 2),
	(16, 11, 5);

insert into Item_Cost values 
('3', '7.99', '2027-07-13', '2027-07-20'),
('2', '11.99', '2027-12-1', '2027-12-26'),
('11', '8.99', '2026-12-20', '2026-12-22'),
('5', '3.99', '2027-04-17', '2027-05-17'),
('10', '9.99', '2026-12-31', '2027-12-31'),
('8', '8.99', '2027-01-01', '2027-03-01'),
('1', '4.99', '2027-05-05', '2027-05-06'),
('2', '4.99', '2027-05-05', '2027-05-06'),
('3', '4.99', '2027-05-05', '2027-05-06'),
('4', '4.99', '2027-05-05', '2027-05-06');

INSERT INTO aisle_shelf
VALUES
	(6, 1),
	(5, 2),
	(3, 3),
	(3, 4),
	(4, 5),
	(2, 6),
	(5, 7),
	(1, 8),
	(6, 9),
	(8, 10),
	(8, 11),
	(8, 12),
	(4, 14);

INSERT INTO buying
VALUES
	(1, 1, 1, '2027-05-05'),
	(1, 4, 1, '2027-05-05'),
	(1, 6, 6, '2027-05-05'),
	(1, 7, 1, '2027-12-12'),
	(1, 8, 1, '2027-12-12'),
	(1, 12, 1, '2027-12-12'),
	(1, 13, 1, '2027-12-12'),
	(2, 14, 1, '2027-07-18'),
	(2, 3, 1, '2027-07-18'),
	(2, 15, 4, '2027-07-18'),
	(2, 16, 2, '2027-07-18'),
	(3, 5, 4, '2027-04-20'),
	(3, 13, 4, '2027-04-28'),
	(4, 1, 5, '2026-12-21'),
	(5, 9, 2, '2026-12-21'),
	(5, 11, 3, '2026-12-21');