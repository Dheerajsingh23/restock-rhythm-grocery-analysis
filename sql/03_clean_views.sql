USE instacart;


CREATE OR REPLACE VIEW products_clean AS
select  p.product_id , replace(p.product_name,'\\', '') as product_name ,a.aisle_id ,a.aisle, d.department_id , d.department
from products as p
JOIN departments as d
on p.department_id = d.department_id 
JOIN aisles as a
on p.aisle_id = a.aisle_id;

-- View 2: orders_clean - all orders plus a gap_group label for days since prior order (handles P01 first orders and P02 30+ cap)

CREATE OR REPLACE VIEW orders_clean AS
select order_id , user_id , eval_set, order_number , order_dow, order_hour_of_day, days_since_prior_order,
CASE
    WHEN days_since_prior_order IS NULL THEN 'first order'
    WHEN days_since_prior_order BETWEEN 0 AND 7 THEN '0-7 days'
    WHEN days_since_prior_order BETWEEN 8 AND 14 THEN '8-14 days'
    WHEN days_since_prior_order BETWEEN 15 AND 21 THEN '15-21 days'
    WHEN days_since_prior_order BETWEEN 22 AND 29 THEN '22-29 days'
    ELSE '30+ days'
END AS gap_group
from orders;



-- View 3: order_products_all - all order lines from prior and train stacked together, with a source column
CREATE OR REPLACE VIEW order_products_all AS
SELECT order_id, product_id, add_to_cart_order, reordered, 'prior' AS source
FROM order_products_prior
UNION ALL
SELECT order_id, product_id, add_to_cart_order, reordered, 'train'
FROM order_products_train;