--select all the customers name in alphabetical oders in ascending order
select distinct full_name
from customers.customers
ORDER BY full_name ASC;


--select all the customers name in alphabetical oders in descending order
select distinct full_name
from customers.customers
ORDER BY full_name DESC;

--select first 5 customers name 

SELECT full_name
FROM customers.customers
limit 5;

--select fisrst 5 customers names in ascending orders

select full_name 
from customers.customers
order by full_name ASC
limit 5;

--select first 5 customer names in descending order

select full_name 
from customers.customers
ORDER by full_name DESC
limit 5;

select *
from "customers"."customers" ;


--select unique combination of state and city 

select  DISTINCT state,city
from "customers"."customers" ;

--select the unique combination of state and city in order
--state in asc
--city in DESC

select distinct state,city
from customers.customers
ORDER by state ASC,city DESC;

select *
from "customers"."customers" ;

select *
from "customers"."customers" 
where cust_id BETWEEN 100 AND 200;

select *
from "customers"."customers" 
limit 5
OFFSET 5;


