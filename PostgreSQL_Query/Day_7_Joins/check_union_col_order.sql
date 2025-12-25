-- Create the customers table

set search_path to daily;
show search_path;
CREATE TABLE customers (
    state VARCHAR(50),
    city VARCHAR(50)
);

-- Create the addresses table
CREATE TABLE addresses (
    city VARCHAR(50),
    state VARCHAR(50)
);

-- Insert data into the customers table (state, city)
INSERT INTO customers (state, city) VALUES
('CA', 'Los Angeles'),
('NY', 'New York');

-- Insert data into the addresses table (city, state)
INSERT INTO addresses (city, state) VALUES
('Chicago', 'IL'),
('Houston', 'TX');

select * from customers ;
select * from addresses;

select state,city 
from customers
UNION

select state 
from addresses;