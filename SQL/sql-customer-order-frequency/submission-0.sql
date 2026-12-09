-- Write your query below
SELECT c.customer_id, c.name
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN product p ON o.product_id = p.product_id
WHERE o.order_date >= '2020-06-01' AND o.order_date < '2020-08-01'
GROUP BY c.customer_id, c.name
HAVING
    SUM(CASE WHEN o.order_date >= '2020-06-01' AND o.order_date < '2020-07-01' THEN p.price * o.quantity ELSE 0 END) >= 100
    AND SUM(CASE WHEN o.order_date >= '2020-07-01' AND o.order_date < '2020-08-01' THEN p.price * o.quantity ELSE 0 END) >= 100;



-- select c.customer_id,c.name 
-- from customer c 
-- join orders o on o.customer_id = c.customer_id
-- join poduct p on p.product_id = o.product_id
-- where o.order_date >= '2020-06-01' AND o.order_date < '2020-08-01'
-- group by c.customer_id,c.name
-- having 
--     sum(case when )