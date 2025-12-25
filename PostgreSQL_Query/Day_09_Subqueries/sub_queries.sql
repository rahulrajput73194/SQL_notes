--Find the customers who places atleast one order.
select * from "sales"."orders";

select  full_name 
from  customers.customers
where  
     cust_id IN  (select  DISTINCT cust_id from sales.orders
      );

--Find the employess earing more than the average salary 

select * from"stores"."employees";

select emp_id,emp_name,salary 
from stores.employees
where salary >(
    select AVG(salary) from stores.employees
);

--Find the products that were never ordered 
select *from "sales"."order_items";
select *from"products"."products";

select distinct prod_id
from products.products 
where 
      prod_id not in  (select distinct prod_id from sales.order_items);



 select distinct prod_id from sales.order_items;
-- select distinct prod_id
-- from products.products ;

select distinct prod_id
from products.products 
where 
      prod_id  in  (select distinct prod_id from sales.order_items);

--Find the emplyess who earn more than the acerage salary of thier department (coreated):

select * from"stores"."employees";
select * from"stores"."departments";





-- select dept_id, AVG(salary) as each_department_average_salary
-- from stores.employees
-- group by dept_id 
-- order by dept_id;




SELECT emp_name,dept_id,salary
from stores.employees o_e
where  salary >
(select AVG(salary)
from stores.employees as i_e
where i_e.dept_id=o_e.dept_id)
order by o_e.dept_id;--correct; 


--Find the stores whose total sales are above  the averga sales across  all stores .

select * from "sales"."order_items" limit 10 ;
select * from "sales"."orders" limit 10;

--step 1
SELECT store_id,sum(total_amount) AS total_sales
from sales.orders
group by store_id ;

--step 2 

select * 
from(
    SELECT store_id,sum(total_amount) AS total_sales
from sales.orders
group by store_id 
) As O ;


--step 3 

select AVG(total_sales) 
from(
    SELECT store_id,sum(total_amount) AS total_sales
from sales.orders
group by store_id 
) As O ;


--Final step   and ANswer  

SELECT store_id,sum(total_amount) AS total_sales
from sales.orders
group by store_id 
having sum(total_amount) >
                         (
                            select AVG(total_sales) 
                            from(
                                   SELECT store_id,sum(total_amount) AS total_sales
                                   from sales.orders
                                   group by store_id 
                                ) As O 

                         );
    
    
---Find Employees who are highest earners in thier department .



select * from stores.employees;


--solution
select emp_name,dept_id,salary 
from stores.employees  as o_e
where salary  =(select  max(salary)
from stores.employees  as i_e
where i_e.dept_id=o_e.dept_id

)
order by o_e.dept_id;


 

