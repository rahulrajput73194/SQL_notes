select * from customers.customers
limit 10;

select * from sales.orders
limit 10;


--using the explain anlalysis to explain how query is running
explain ANALYse
select *
from products.products
where price > 2000
