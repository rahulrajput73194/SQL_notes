Select * 
from sales.orders;
--Calculate toatl number of orders
select 
      count(*)
from sales.orders;

select 
      count(order_id)
from 
     sales.orders;


--How many customers have provided the age ?

-- Select * 
-- from "customers"."addresses";

Select * 
from "customers"."customers";

select 
      count(age)
from 
      customers.customers;      


update "customers"."customers"
set age=NULL
where cust_id =3;

Select * 
from "customers"."customers"
where cust_id =3;
--How many categories are available in my products table ?
select 
      count(category ) 
from 
     "products"."products";



select 
      *
from 
     "products"."products";

--How many Unique categories are available in my products table ?
select 
      count(distinct category ) 
from 
     "products"."products";



--Calculate the total revenue or total sales from the sales table ?
select * 
from "sales"."orders";

select 
      sum(total_amount) as total_sales
from "sales"."orders";

--Calculate the total sales order_status wise

-- select 
--       order_status,  sum(total_amount) as total_sales --Wrong becaouse order_status is non aggregate col. so it should be written with group by 
-- from "sales"."orders";
--correct answer 
select 
      order_status, sum(total_amount) as total_sales
from "sales"."orders"
GROUP BY  order_status;

--Calculate the total quantity sold per product
select * 
from "sales"."order_items";

select 
       prod_id,sum(quantity) as total_quantity_per_product
from "sales"."order_items"

GROUP BY prod_id;

--now give me the top 5 records
select 
       prod_id,sum(quantity) as total_quantity_per_product
from "sales"."order_items"

GROUP BY prod_id 
order by total_quantity_per_product DESC
Limit 5;


SELECT 
        state,city ,count(cust_id)
from customers.customers
group by state,city;

SELECT 
        state,city ,count(cust_id) as no_of_cust
from customers.customers
group by state,city
HAVING count(cust_id)>750
order by no_of_cust DESC; 

SELECT *
from
"sales"."orders";

select 
       sum(total_amount),min(total_amount),max(total_amount),avg(total_amount)
from sales.orders;
