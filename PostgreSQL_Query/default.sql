show search_path ;
set search_path to daily;

create table ex_10(
    id Serial PRIMARY key,
    city text DEFAULT 'banglore'
);

insert into ex_10
VALUES(1);

select * from ex_10;
insert into ex_10
VALUES(2,'lucknow');

create table example_20(
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_ text DEFAULT CURRENT_USER,
    role_ text DEFAULT CURRENT_ROLE,
    schmea_ text DEFAULT CURRENT_SCHEMA
);
insert into example_20
 default values;
 select * from example_20;