select * 
from "stores"."stores";

select * 
from "stores"."departments";

select stores.stores.store_name
from stores.stores

Union
select stores.departments.dept_name 
from stores.departments
limit 5;

--Union and Union all

select * from "customers"."customers";


select * from "customers"."addresses";


select city,state from "customers"."customers"

Union all
select city,state from "customers"."addresses";

--Only UNion removes dupliactes
select city,state from "customers"."customers"

Union 
select city,state from "customers"."addresses";

select state,city from "customers"."customers"

Union all
select city,state from "customers"."addresses";

--list all the products with order/return status 

select * from "sales"."order_items";
select * from"sales"."returns";


select DISTINCT prod_id,'Ordered' as status 
from "sales"."order_items"
Union 
select distinct prod_id,'Returned' as status 
from "sales"."returns";

--both will have same results becoause every row is unique
select DISTINCT prod_id,'Ordered' as status 
from "sales"."order_items"
Union  all
select distinct prod_id,'Returned' as status 
from "sales"."returns";

--Merges active buyers and reviwers for marketing insights
select * from"marketing"."campaigns";
select * from "marketing"."email_clicks";
select *  from  "marketing"."ads_spend";

select * from "customers"."reviews";

select * from"sales"."orders";

select  from "customers"."reviews";

select * from"sales"."orders";

--solution 

select distinct cust_id,'Active_Buyers' as cut_type
from sales.orders 
Union 
select DISTINCT cust_id ,'Active_Reviewrs' as cust_type 
From customers.reviews;