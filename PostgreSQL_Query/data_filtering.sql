select *
from products.products
where price >200;

--select all the products for elctronics and price<5000

select *
from products.products
where price >5000 AND category='Electronics';

select * 
from customers.customers;
select * 
from customers.customers
where state='Punjab';
select * 
from customers.customers
where state !='Punjab';

select * 
from customers.customers
where state is not 'Punjab';
select * 
from customers.customers
where state <>'Punjab';

select * 
from customers.customers
where state ='Delhi' OR state='Mumbai';


select 
       DISTINCT city
       from customers.customers;


SELECT * 
from customers.customers
WHERE city IN ('Delhi','Mumbai','Bhopal','Thane');

---------------Data Filtering------

--select customers from delhi or mumabi

SELECT
      *
FROM
customers.customers
WHERE
city='Delhi'
OR
city='Mumbai';
select * 
from customers.customers
where city IN ('Delhi','Mumbai');

SELECT * 
FROM products.products
where category !='Books' AND category !='Fashion';


SELECT * 
FROM products.products
where category not IN('Books','Fashion');



show SEARCH_path ;
select current_database();

----Use of BETWEEN ---
--Ques. Select all the records from oders table where toatl_amount is between
--1000 and 50000
--1 ONe way to write 
select *
from sales.orders
WHERE
     total_amount > 1000
     AND
     total_amount < 5000;


--2. and Best way to write


select * 
from sales.orders
where total_amount BETWEEN 1000 AND 5000;

--select all the orders from the orders table where order_date is 2024 and total amount is between 
--5000 and 10,000

SELECT *
from sales.orders
WHERE
     (total_amount BETWEEN 5000 AND 10000)
     AND 
     (order_date BETWEEN '2023-12-31' AND '2025-01-01');


SELECT distinct order_date
from sales.orders
order by order_date;


--USE OF LIKE keyword
SELECT * 
from  customers.customers
where full_name LIKE 'S%';
