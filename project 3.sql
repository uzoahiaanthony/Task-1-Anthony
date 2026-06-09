create table project_3(order_id varchar, date date,customer_id varchar,product varchar,quantity int,
unit_price decimal,shipping_address varchar,payment_method varchar,order_status varchar,
tracking_number varchar,items_in_cart int,coupon_code varchar,referral_source varchar,
total_price decimal)

select * from project_3;

alter table project_3 
alter column quantity type decimal;

select customer_id,referral_source,items_in_cart
from project_3
where order_status = 'delivered'
order by total_price desc;


SELECT customer_id, 
SUM(total_price) AS total_spent, 
AVG(total_price) AS average_order_value
from project_3
WHERE order_status ilike 'delivered'
GROUP BY customer_id
order by total_spent;


SELECT product, COUNT(*) 
FROM project_3
GROUP BY product;

ORDER BY total_spent DESC;



