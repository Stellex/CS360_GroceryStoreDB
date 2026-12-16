-- view to see where all products are displayed in store --
select * from gs_overview;

-- view Audit to see all items bought by who and when --
select * from all_bought;

-- View to see totals of all visits by who and difference in discounts/price hikes --
select * from all_visits;

-- queries to get user id and buy logs.
select * from gs_user;
select * from buying;

-- (user, product, quantity, date) --
CALL buy_item(4, 4, 1, '2026-12-15');

-- Buying steak in quantities that empty at least 1 shelf --
select product_displayed(15);
CALL buy_item(4, 15, 8, '2026-12-15');