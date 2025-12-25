show search_path ;
select * from "customers"."customers";

select * from  "sales"."orders"
limit 10;

select order_status,count(order_id) as no_of_orders
from "sales"."orders"
group by order_status 
order by no_of_orders;

select order_status,max(total_amount) as max_amount
from "sales"."orders"
group by order_status 

--Serilaise the data on the basis of join_date of customers and give me the name of the customer who joine second .

with filtered_customers AS(
    select full_name,join_date
    from "customers"."customers"
    limit 10

),
--now serialise the data using Row_Number func.

ranked_customers as(
    select *,
     Row_Number() over(order by join_date) as rank_asc,
     Row_Number() over(order by join_date desc) as rank_desc

     from filtered_customers

)
--find out who joined at second place
-- select * from ranked_customers;
select * from ranked_customers where rank_asc=2;



--Give the seat number to the employees alphabetically on the basis of emp_name 
select emp_name,
Row_Number() over (order by emp_name) as seat_no
from"stores"."employees";

--serailise the stores within each region 
select * 
from "stores"."stores";

select store_name,region,
Row_Number() over(order by store_name) as store_no
from "stores"."stores";

select region,count(store_id)
from "stores"."stores"
group by region ;

select store_name,region,
Row_Number() over(partition by region order by store_name) as store_no
from "stores"."stores";

--rank the products within each category by price 

select prod_name ,category,price,
rank() over (partition by category order by price) as rank_
from "products"."products";

--also can this happen to select top 1 ranks in category rememeber 
--cannot use where on window function becaouse window column does not lies in the original table and gets created after the where clause gets executed
select * 
from(
        select prod_name ,category,price,
Row_Number() over (partition by category order by price) as rank_
from "products"."products"

)
where rank_ in (1);


--2nd highest salry per department 
select * 
from "stores"."departments";

--solution
with filtered_table AS(
    select emp_name,dept_id,salary,
Row_Number() over (partition by dept_id order by salary desc) as salary_rankings

from"stores"."employees"

)
select * from filtered_table
where salary_rankings=2;


--rank the stores within each region by total sales 

select * 
from "stores"."stores";

select * from "finance"."revenue_summary";
 


with filtered_table1 AS(
       --this will combine all the required columns together 
        select a.store_id,a.region,b.total_sales
from stores.stores as a 
inner join finance.revenue_summary as b 
ON a.store_id=b.store_id


)
select * ,
rank() over (partition by region order by total_sales desc)  AS rank_region_wise

from filtered_table1;