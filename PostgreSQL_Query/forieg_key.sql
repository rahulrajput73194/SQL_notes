show search_path ;
set search_path to daily;

create table parent(
    id serial PRIMARY KEY,
    name text
);

create table child(
    child_id serial primary key,
    id int REFERENCES parent(id) ---syntax to define a foreign key 
);


SELECT * from parent;
SELECT * from child;


insert into parent(name)
values('Rahul');

insert into parent(name)
values('Tanishq');

--Now we can only insert id =1,2 in child table becaouse its foriegn key it sould have values 
--matching to the parent table id col
INSERT into child(id)
values(1);
--can not insert 3 bacouse it is not present in parent id table 
INSERT into child(id)
values(3);

