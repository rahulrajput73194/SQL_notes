--Find the total orders per customer using a CTE
select * from "customers"."customers";
select * from"sales"."orders";


--solution 

with customer_order AS(
    select cust_id ,count(order_id) as total_orders
from sales.orders
group by cust_id
)

select * 
from customer_order;

--Find thhe top 3 stores by revenue 
select * from 


