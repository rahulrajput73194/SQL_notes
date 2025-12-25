create schema TCL;
show search_path ;
set search_path to tcl;


create table retail_workers(
order_id  serial primary key ,
cust_id text,
amount numeric (10,2)
);

select * 
from "tcl"."retail_workers"



--Transsaction Control commnads 
--step 1
BEGIN;
--step 2 whatever SQL Query you write it 
insert into "tcl"."retail_workers" 
values('1','Ramesh',1200.00);
--step 3
commit ;


delete  from "tcl"."retail_workers"
where order_id =2

BEGIN;
delete  from "tcl"."retail_workers"
where order_id =1
rollback;


create table ratail_payments (
    pay_id serial primary key ,
    order_id int ,
    pay_mode varchar(20),
    amount numeric (10,2)
);"tcl"."ratail_payments"

select * from ratail_payments;

--start the another rtransaction 
BEGIN;
--order placed
insert into tcl.retail_workers 
values ('2','Arpit',900.00);
--create a save point after this query 

savepoint after_order;


insert into ratail_payments
values(101,3,'UPI',900.00);
--payment failed 

rollback to after_order;
commit ;


--multi level transaction   
show search_path ;
set search_path to tcl;


create table retail_inventory(
    prod_id int primary KEY ,
    stock int 
);
select * from "tcl"."retail_workers";
select * from "tcl"."ratail_payments";
select * from "tcl"."retail_inventory";

insert into tcl.retail_inventory
values(1,50);--this will be a permanent chnag esince it was done without TCL 
--start
BEGIN ;

update tcl.retail_inventory
set stock=stock-5
where prod_id=1;

insert into tcl.retail_workers 
values ('3','Archana',5000.00);

commit ;

BEGIN ;
savepoint before_scan;
update tcl.retail_inventory
set stock=stock-5
where prod_id=1;


insert into tcl.retail_workers 
values ('4','Arun',6000.00);
rollback to before_scan;

commit ;

select * from  test_table

BEgin ;
create table test_table(
    id int 
);
commit;


 
