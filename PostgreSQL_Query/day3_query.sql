show search_path;
set search_path to core ;
select * from dim_brand ;


set search_path to sales; --changing the schema to sales to access its tables 

-- selecting all data from the orders table
select * from orders;
--select the particular columns 
select order_id,cust_id,total_amount
from orders;


--use Order By to sort the data 
select order_status,order_id,total_amount
from orders
order by order_status ;

--change the schema to products 
set search_path to products;

select  distinct brand
from products
order by brand;

