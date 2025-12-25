select  prod_id ,category,price , (price-(price*5)/100) as price_after_discount
from products.products
where category='Electronics';