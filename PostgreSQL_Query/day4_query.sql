select current_database();--to check the current database i.e selected
show search_path;--to check the current schma selcted 
set search_path to daily;--to change the schema 
--create a table with constraints 
drop table if exists nn_ex_1;
create table nn_ex_1(
id serial primary key,
dept_name varchar(100) not null 
);
--insert in the table
insert into nn_ex_1 
values('1','Computer_sceince');

insert into nn_ex_1(dept_name)
values('finance');
insert into nn_ex_1(dept_name)
values('Sports');



select * from nn_ex_1;


--example 2 multiple not null coilumns
drop table if exists nn_ex_2;
create table nn_ex_2(
id serial primary key,
name text not null ,
email text not null,
city text
);
insert into nn_ex_2(name,email,city)
values('RAHUL','rahul@gmail.com','Dehradun');

select * from nn_ex_2;
insert into nn_ex_2(name,email,city)
values('RAHUL','yahoo.com','Dehradun');

--example number 3
create table example_3(
phone text
);


select * from example_3;
insert into example_3(phone)
values(null),('765432180');
--to make changes in the existing table use alter command 
alter table example_3
alter column phone set not null ;

--check where value of phone col is null 
select * from example_3
where phone is null;

--update the table so that we can use the alter command
update example_3
set phone ='unknown'
where phone is null ;


---example 4 with default contraint 
drop table if exists example_4;
create table example_4(
created_on timestamp not null default current_timestamp,
name varchar(100)
);
insert into example_4(name)
values('Rahul Rajput');

select * from example_4;

