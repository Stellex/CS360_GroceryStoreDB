-- Get all visits with both prices --
CREATE OR REPLACE VIEW all_visits as(
	with total_base as(
		select 
			user_name, 
			day_bought, 
			SUM(base_cost) as total_base 
		from all_bought
		group by user_name, day_bought
	),
	total_final as(
		select 
			a.user_name, 
			a.day_bought, 
			SUM(COALESCE(i.set_cost, a.base_cost))::NUMERIC(10,2) as total_final
		from all_bought a
		left join item_cost i
			on i.product_id = a.product_id
			and a.day_bought BETWEEN i.start_date AND i.end_date
		group by user_name, day_bought
	)
	select a.user_name, a.day_bought, b.total_base, f.total_final
	from all_bought a
	join total_base b
		on a.user_name = b.user_name AND a.day_bought = b.day_bought
	join total_final f
		on a.user_name = f.user_name AND a.day_bought = f.day_bought
	group by a.user_name, a.day_bought, b.total_base, f.total_final
);