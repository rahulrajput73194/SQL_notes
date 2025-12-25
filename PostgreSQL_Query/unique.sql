show search_path;
set search_path to daily;
SELECT * from nn_ex_1;


CREATE TABLE ex_unique(
    id serial primary key,
    email_id varchar(100) unique
);

insert into ex_unique(email_id)
values('rahul@73194gmail.com');

SELECT * from ex_unique;
--inserting the same value again in the email column and it will throw error becaouse of UNIQUE constraint here
insert into ex_unique(email_id)
values('rahul@73194gmail.com');

--we can insert multiple null values in UNIQUE constraint becaouse for unique each null value is different 
insert into ex_unique(email_id)
values(null);