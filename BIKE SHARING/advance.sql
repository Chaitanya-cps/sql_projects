#21. Show each customer’s latest order (use MAX date + JOIN).
select concat(c.first_name," ",c.last_name) as name,o.order_id,o.order_date
from customers c
join orders o 
on o.customer_id=c.customer_id
where o.order_date=(
select max(order_date) from orders
where customer_id=c.customer_id);

#22. Find customers whose spending is above the overall average spending.
WITH spend AS (
    SELECT concat(c.first_name," ",c.last_name) as name,
           SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY name
),
avg_spend AS (
    SELECT AVG(total_spent) AS avg_val FROM spend
)
SELECT s.*
FROM spend s, avg_spend a
WHERE s.total_spent > a.avg_val;

#23. Identify the brand contributing the highest revenue.
select b.brand_name as name,round(sum(oi.quantity*oi.list_price)) as revenue
from brands b
join products p on p.brand_id=b.brand_id
join order_items oi on oi.product_id=p.product_id
group by name
order by revenue desc;

#24. For each customer, show order count, total spend, and average order value.
select concat(c.first_name," ",c.last_name) as name,
count(o.order_id) as orders,
round(sum(oi.quantity*oi.list_price)),
round(avg(oi.quantity*oi.list_price))
from customers c
join orders o on o.customer_id=c.customer_id
join order_items oi on o.order_id=oi.order_id
group by name
order by orders desc;

#25. Find all orders that were delayed (ship_date > required_date).
select * from orders
where shipped_date > required_date;

#26. Detect customers who only purchase high-value products (above overall avg price).
with cust as(
select concat(c.first_name," ",c.last_name) as name,
p.list_price as price
from customers c
join orders o on o.customer_id=c.customer_id
join order_items oi on oi.order_id=o.order_id
join products p on p.product_id=oi.product_id 
)

select cu.name ,round(cu.price) as price
from cust cu
where cu.price>(
select avg(list_price) from products)
order by cu.price desc;




