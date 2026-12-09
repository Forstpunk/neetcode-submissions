select s.seller_name from seller s where seller_id not in (select seller_id from orders WHERE sale_date >= '2020-01-01' AND sale_date <= '2020-12-31')
order by s.seller_name asc;
