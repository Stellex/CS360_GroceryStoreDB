CREATE OR REPLACE VIEW all_bought AS
	select u.*, p.*, b.quantity, b.day_bought
	from gs_user u
	left join buying b
		on u.user_id = b.user_id
	join product p
		on b.product_id = p.product_id;