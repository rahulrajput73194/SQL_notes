

create table daily.ex_1 (
    id int,
    name varchar(20)
);

insert into daily.ex_1 
values(1,'A'),(2,'B'),(3,'C');

select * from daily.ex_1;

--creating the materialize view 

create MATERIALIZED VIEW daily.mv_ex AS
select *
 from daily.ex_1

 --accessing the view 
 select * from daily.mv_ex;

 --update the original table
 insert into daily.ex_1 
values(1,'A'),(2,'B'),(3,'C');
--check the original table 
select * from daily.ex_1;
---check the MV if it is updated or not it will not update
select * from daily.mv_ex;

--now to update the chnages refresh the MV
refresh MATERIALIZED VIEW daily.mv_ex;
select * from daily.mv_ex;
