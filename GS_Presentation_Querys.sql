-- View stock tables (Independent) -- IAN
select * from product;
select * from shelf;
select * from aisles;
select * from gs_user;

-- View stock tables (RELATIONSHIPS) -- ADEN
select * from displayed;
select * from stored;
select * from item_cost;
select * from aisle_shelf;
select * from buying;

-- view to see where all products are displayed in store --
select * from gs_overview;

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

-- view Audit to see all items bought by who and when --
select * from all_bought;

-- View to see totals of all visits by who and difference in discounts/price hikes --
select * from all_visits;

-- Trigger Testing: Shelf Overloaded -- NATHANIEL
insert into displayed
VALUES
	(1, 1, 100);

-- Trigger Testing: Incompatible storage temps -- NATHIANIEL
insert into displayed
VALUES
	(4, 1, 1);

-- (user, product, quantity, date) -- ADEN
CALL buy_item(4, 4, 1, '2026-12-15');

-- Buying steak in quantities that empty at least 1 shelf -- IAN
select product_displayed(15);
CALL buy_item(4, 15, 8, '2026-12-15');