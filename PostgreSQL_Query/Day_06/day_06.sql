--Use of CASE command
--Ques. Categorise the total amount on the basis of given conditions 

SELECT 
      
      CASE
          WHEN total_amount > 100000 THEN 'Excellent'
          WHEN total_amount > 50000 THEN 'Good'
          WHEN total_amount > 25000 THEN 'Average'
          WHEN total_amount > 10000 THEN 'Bad'
          ELSE 'Very Bad'

      END AS customers_category_rating
FROM sales.orders;    

--now count how many times it is getting 
SELECT 
      
      CASE
          WHEN total_amount > 100000 THEN 'Excellent'
          WHEN total_amount > 50000 THEN 'Good'
          WHEN total_amount > 25000 THEN 'Average'
          WHEN total_amount > 10000 THEN 'Bad'
          ELSE 'Very Bad'

      END AS customers_category_rating,
      count(*)
FROM sales.orders
GROUP   BY customers_category_rating;

--Categorise products on the basis of its price as premium |mid_range|Budget

select
       prod_name,
       price,
       CASE
           WHEN price>50000 THEN 'Premium'
           WHEN price BETWEEN 20000 AND 49999 THEN 'Mid Range'
           ELSE 'Budget'
       END As prodcut_category

from "products"."products";
--Instead of using the same condition multiple times use 'IN' command it is better than doing this 
select 
      full_name,
      city,
      CASE
          When city IN ('New Delhi','Chandigarh','Mumbai','Banglore','Kolkata')  Then 'Metro'
          else 'non-metro'
      END AS city_type
from customers.customers
limit 200;


--handle the missing values and categorize the age on the basis of the condditions that are given 

SELECT 
      full_name,
      COALESCE (age,0) as actual_age,
      CASE
          when COALESCE(age,0)=0 then 'unknown'
          when age> 25 then 'young'
          when age BETWEEN 25 and 45 then'adult'
          when age BETWEEN 46 and 60 then 'mid range'
          else 'senior_citizen'
      END as age_group


from customers.customers;


