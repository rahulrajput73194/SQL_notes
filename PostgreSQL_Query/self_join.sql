--show employees working in the same departments

select *
from "stores"."employees";
select *
from "stores"."departments";


select e.emp_name,d.dept_name
from stores.employees as e 
inner join stores.departments as d 
ON e.dept_id=d.dept_id
group by e.emp_name,d.dept_name 
order by d.dept_name ;



--Find the pairs of cities in the same state 
select * 
from "customers"."addresses";
--CTE's Defination 

with distinct_city As (
    select distinct state,city 
    from "customers"."addresses"
)
SELECT  c1.city,c2.city
from distinct_city as c1
inner join distinct_city as c2
ON c1.state=c2.state
AND c1.city < c2.city
where c1.state='Bihar'; 







































































































































































































