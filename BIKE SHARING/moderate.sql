# 11. List all orders along with customer names.
select concat(c.first_name," ",c.last_name) as name,o.order_id,o.order_date
from customers as c
join orders as o
on o.customer_id=c.customer_id;

#12. Find each product’s total quantity sold.
select p.product_name,sum(oi.quantity) as total
from order_items as oi
join products as p
on p.product_id=oi.product_id
group by p.product_name
order by total desc;

#13. Find total revenue generated for each product.
select p.product_name,
round(sum(oi.quantity*p.list_price-oi.discount)) as total
from order_items as oi
join products as p
on p.product_id=oi.product_id
group by p.product_name
order by total desc;

#14. Show the number of orders placed by each customer.
select concat(c.first_name," ",c.last_name) as name,
count(o.order_id) as total
from customers as c
join orders o
on c.customer_id=o.customer_id
group by name
order by total desc;

#15. Find the employee who handled the highest number of orders.
select concat(s.first_name," ",s.last_name) as name,
count(o.order_id) as total
from staffs as s
join orders as o
on s.staff_id=o.staff_id
group by name
order by total desc;

#16. List all products supplied by each brand.
select b.brand_name,p.product_name
from brands b
join products p
on p.brand_id=b.brand_id
order by b.brand_name;

#17. Find the top 5 cities with the most customers.
select city,count(*) customer_count
from customers
group by city
order by customer_count desc
limit 5;

#18. Find the monthly sales count (number of orders per month).
select month(order_date) as month,
count(*) monthly_order
from orders
group by month
order by monthly_order desc;

#19. Get the average order value for each customer.
select concat(c.first_name," ",c.last_name) as name,
avg(oi.list_price) as price
from customers c
join orders o
on o.customer_id=c.customer_id
join order_items oi
on o.order_id=oi.order_id
group by name
order by price desc;

# 20. List customers who have never placed an order.
select concat(c.first_name," ",c.last_name) as name,o.order_id
from customers c
left join orders o
on o.customer_id=c.customer_id
where o.order_id is null;



