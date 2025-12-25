--Conact functions 
select * ,
concat(full_name,' ',city)
from "customers"."customers"

select full_name ,
left(full_name,POSITION(' ' in full_name)-1)
from "customers"."customers"

select full_name ,
RIGHT(full_name,5)
from "customers"."customers"

select full_name,
lower(full_name),
upper(full_name), 
initcap(lower(full_name))
from "customers"."customers";