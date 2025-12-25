select * 
from sales.orders;

select * 
from customers.customers;

select *,customers.customers.full_name
from sales.orders
left join  customers.customers
ON  sales.orders.cust_id = customers.customers.cust_id;

--Fetch order_items with correspomding prodcut names 
select count(*) as total_rows_in_items 
from "sales"."order_items"
;

select count(*) as total_rows_in_products 
from "products"."products"
;


select * --it will give all the columns from bot the tables 
from sales.order_items as s 
Inner join products.products as p 
ON s.prod_id=p.prod_id;


select count(*)  as inner_join
from sales.order_items as s 
Inner join products.products as p 
ON s.prod_id=p.prod_id;

select count(*) as left_join
from sales.order_items as s 
Left join  products.products as p 
ON s.prod_id=p.prod_id;


select count(*) as right_join
from sales.order_items as s 
right join products.products as p 
ON s.prod_id=p.prod_id;

select count(*) as full_join
from sales.order_items as s 
Full join products.products as p 
ON s.prod_id=p.prod_id;


--LIst all the customers and their orders(including those without any )
select * 
from "sales"."orders"
limit 10
;

select *
from customers.customers
limit 10
;



select * 
from customers.customers as c
left join sales.orders as o 
ON c.cust_id=o.cust_id
order by c.cust_id;


--list stores and employeess (including stores without employess)
select * 
from "stores"."stores"
limit 10
;

select *
from "stores"."employees"
limit 10
;

--Department wise total sales across stores 

select *
from "sales"."orders"
limit 5
;

select *
from "stores"."stores"
limit 5
;
select *
from "stores"."departments"
limit 5
;


select  s.store_name,d.dept_name,sum(o.total_amount) as total_sales


from stores.stores AS s 
Inner join stores.employees AS e 
    ON s.store_id=e.store_id    
Inner join stores.departments as d 
     ON d.dept_id=e.dept_id
Inner Join sales.orders AS o 
     ON o.store_id=s.store_id

Group by  s.store_name,d.dept_name 
order by s.store_name, total_sales desc;