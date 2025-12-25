--Find the cutomers who join year is same as the current year and create a view for that 

Create view customers.vw_active_customers_list AS --schema.name
select * 
from "customers"."customers"
where EXTRACT(year from join_date)=EXTRACT(year from CURRENT_DATE);


select * from customers.vw_active_customers_list;


--Find the product detalis with thier supplier information 
create view products.vw_product_catalog AS
select p.*,s.supplier_name
from products.products as p 
inner join products.suppliers as s
ON p.supplier_id=s.supplier_id;
---acccesssing the view 
select * 
from  products.vw_product_catalog




