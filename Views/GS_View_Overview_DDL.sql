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