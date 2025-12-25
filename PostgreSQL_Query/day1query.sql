Create Schema daily;



Create table daily.products(
product_id serial primary key,
product_name varchar(50),
category varchar(50),
price numeric(10,2),
discount real,
stock int
);


insert into daily.products(product_name,category,price,discount,stock)
values('Basmati Rice','Grocery',538.78, 0.9  ,50);

select * from daily.products;

set search_path to daily;
select * from products;



Create table Customer(
customer_id serial primary key,
name varchar(50),
city varchar(50),
address text,
discount real,
stock int
);

create table orders(
order_id serial primary key,
customer_id int,
order_date date default current_date,
delivery_timesatmp timestamp default now(),
expected_delivery interval
);

insert into orders(customer_id,expected_delivery)
values(1,interval '3 days');

select * from orders;

