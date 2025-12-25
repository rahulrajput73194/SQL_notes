show search_path;
set search_path to daily;

CREATE TABLE primary_table(
    id serial PRIMARY KEY,
    name text
);

insert into primary_table(name)
values('RAM');

SELECT * from primary_table;

--will throw error cannot have null in primary key
insert into primary_table(id,name)
values(null,'RAM');

--will throw error cannot have dupliacates in primary key
insert into primary_table(id,name)
values(2,'RAM');