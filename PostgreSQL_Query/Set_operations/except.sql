--Find the products that wre never purchased

select prod_id from "products"."products"  --all products
except 
select distinct prod_id from "sales"."order_items";--products that were purchased



----ANY AND ALL OPERATORS

--Find the stores with baove average revenue 
select * from "stores"."stores";

select distinct store_id
 from sales.orders
 order by store_id ;

 select * from "stores"."stores";

--store wise total sales 
-- with store_wise_total_sales as (
-- select store_id ,sum(total_amount ) as total_revenue
-- from sales.orders
-- group by store_id
-- order by store_id

-- ),

-- region_wise_average_sales as (

--     select s.region ,avg(o.total_amount) as avergae_region
--     from stores.stores as s
--     Inner join sales.orders as o 
--     on s.store_id=o.store_id
--     group by s.region 

-- )

-- select 

-- select * from  region_wise_average_sales


--step 1:We dont have store wise total sales we need to calculate the store wise totoal sales first

with store_wise_total_sales as (

    select store_id,sum(total_amount) as total_sales 
    from sales.orders 
    group by store_id
    order by store_id
),
--step:2 we dont have region wise average sales 

region_wise_average_sales as (
select s.region, avg(o.total_amount) as region_avg
from sales.orders as o 
inner join stores.stores as s 
ON o.store_id=s.store_id
group by s.region

)


select s.store_id,s.store_name,ss.total_sales,rs.region_avg
from stores.stores as s 
inner join store_wise_total_sales as ss 
on s.store_id =ss.store_id
inner join region_wise_average_sales as rs
on s.region=rs.region and ss.total_sales > rs.region_avg ;


--every store has total sales greater than average region_wise_sales  

