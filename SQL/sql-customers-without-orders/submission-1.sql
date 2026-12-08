-- Write your query below
select name from customers where ID not in (select customer_id from orders)