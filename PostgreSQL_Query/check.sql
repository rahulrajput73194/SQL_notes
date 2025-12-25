show search_path ;
set search_path to daily;
drop table if EXISTS example;

--same
create table example(
    sales numeric,
    mrp NUMERIC,
    CONSTRAINT sales_constraint_name --explicit user defined name to contraint
    CHECK( sales<=MRP)
);
--both definations are same
create table example(
    sales numeric,
    mrp NUMERIC,

    CHECK( sales<=MRP)
);

insert into example values(100,200);--condition true

insert into example values(200,200);--true

insert into example values(300,200);--false it wont executed

SELECT * from example;