# 1. List all customers with their first name, last name, city, and state.
select concat(first_name," ",last_name) as name,city,state
from customers;

#2. Find all products priced above $500.
select * from products
where list_price>500;

# 3. Show the total number of products in each category.
select c.category_name,count(*)
from products as p
join categories as c
on c.category_id=p.category_id
group by c.category_name;

# 4. Employees (staff) who are active.
select * from staffs
where active=1;

#5. Find all orders placed in the year 2017.
select * from orders
where year(order_date)=2017;

 #6. Show the top 5 most expensive products.
 select * from products
 order by list_price desc
 limit 5;
 
 #7. List all shippers and their phone numbers.
 select store_name,phone from stores;
 
 # 8. Display all suppliers located in the USA.
 select * from stores
 where state="USA";
 
 # 9. Find products that are currently in stock (quantity > 0).
 select p.product_name,s.quantity
 from products as p
 join stocks as s
 on p.product_id=s.product_id
 where s.quantity>0;
 
# 10. Show all customers whose last name starts with 'S'.
select  * from customers
where last_name like "S%";