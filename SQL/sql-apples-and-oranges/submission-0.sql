-- Write your query below
select s.sale_date,s.sold_num - o.sold_num as diff from sales s
join sales o on s.sale_date = o.sale_date
where s.fruit = 'apples' AND o.fruit = 'oranges'
order by s.sale_date 