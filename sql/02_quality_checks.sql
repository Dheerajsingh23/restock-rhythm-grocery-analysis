USE instacart;

-- Check 1: row counts of all 6 tables vs the source CSV files
SELECT 'departments' AS table_name, COUNT(*) AS row_count FROM departments
UNION ALL
SELECT 'aisles', COUNT(*) FROM aisles
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_products_train', COUNT(*) FROM order_products_train
UNION ALL
SELECT 'order_products_prior', COUNT(*) FROM order_products_prior;


-- Check 2: orphan rows - product_id in order_products_prior that does not exist in products (expected 0)

select count(*) as orphan_products_prior

from order_products_prior as op
left join
products as p
on op.product_id = p.product_id
where p.product_id is null;


-- Check 3: orphan rows - product_id in order_products_train that does not exist in products (expected 0)

select count(*) as orphan_products_train
from order_products_train as ot
LEFT JOIN products as p
on  ot.product_id = p.product_id
where p.product_id is NUll;

-- Check 4: products_clean has all products (expected 49688)
select count(* )
from products_clean;


-- Check 5: spot check P12 fix - product 218 name without backslash
select product_id , product_name
from products_clean
where product_id = 218;

-- Check 6: orders_clean has all orders (expected 3421083)
select count(*) from orders_clean;

-- Check 7: orders per gap_group - first order must equal 206209 and 30+ days must equal 369323
select gap_group ,count(order_id)
from orders_clean
group by gap_group;

-- Check 8: order_products_all has all order lines from prior + train (expected 33819106)

select source , count(*) as row_count
from order_products_all
group by source;

