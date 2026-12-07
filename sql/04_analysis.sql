USE instacart;


-- Q1a: reorder rate by department - which departments build buying habits (all order lines: prior + train)


SELECT
    p.department,
    SUM(t.total_items) AS total_items,
    SUM(t.reordered_items) AS reordered_items,
    ROUND(SUM(t.reordered_items) / SUM(t.total_items) * 100, 2) AS reorder_rate_pct
FROM (
    SELECT product_id,
           COUNT(*) AS total_items,
           SUM(reordered) AS reordered_items
    FROM order_products_all
    GROUP BY product_id
) AS t
JOIN products_clean AS p
    ON t.product_id = p.product_id
GROUP BY p.department
ORDER BY reorder_rate_pct DESC;

-- Q1b: reorder rate by aisle - which specific aisles build buying habits (all order lines: prior + train)

SELECT
    p.aisle,
    SUM(t.total_items) AS total_items,
    SUM(t.reordered_items) AS reordered_items,
    ROUND(SUM(t.reordered_items) / SUM(t.total_items) * 100, 2) AS reorder_rate_pct
FROM (
    SELECT product_id,
           COUNT(*) AS total_items,
           SUM(reordered) AS reordered_items
    FROM order_products_all
    GROUP BY product_id
) AS t
JOIN products_clean AS p
    ON t.product_id = p.product_id
GROUP BY p.aisle
ORDER BY reorder_rate_pct DESC;



-- Q2: orders by day of week and hour of day - when demand peaks (all 3,421,083 orders; feeds the heatmap)

select order_dow , order_hour_of_day , count(*) as total_orders
from orders_clean
group by order_dow , order_hour_of_day 
order by order_dow , order_hour_of_day ;



-- Q3: share of repeat orders by days since prior order - weekly vs monthly shoppers (first orders excluded)
SELECT
    gap_group,
    COUNT(*) AS repeat_orders,
    ROUND(COUNT(*) * 100 / (SELECT COUNT(*)
                            FROM orders_clean
                            WHERE days_since_prior_order IS NOT NULL), 2) AS pct_of_repeat_orders
FROM orders_clean
WHERE days_since_prior_order IS NOT NULL
GROUP BY gap_group
ORDER BY MIN(days_since_prior_order);


-- Q4: top 10 most reordered products - the best candidates for "Buy again" reminders (all order lines: prior + train)

SELECT 
p.product_name,
p.department,
t.total_items,
t.reordered_items,
ROUND(t.reordered_items/t.total_items * 100,2) as reorder_rate_pct
from
(select product_id ,
count(*) as total_items,
sum(CASE WHEN reordered = 1 THEN 1 ELSE 0  END) as reordered_items
from order_products_all
group by product_id
) as t
JOIN products_clean AS p
on t.product_id = p.product_id
order by t.reordered_items DESC
LIMIT 10;




-- Q5: top 10 anchor products - most often added to cart first (all order lines: prior + train)
SELECT
    RANK() OVER (ORDER BY t.times_added_first DESC) AS anchor_rank,
    p.product_name,
    p.department,
    t.times_added_first
FROM (
    SELECT product_id,
           COUNT(*) AS times_added_first
    FROM order_products_all
    WHERE add_to_cart_order = 1
    GROUP BY product_id
) AS t
JOIN products_clean AS p
    ON t.product_id = p.product_id
ORDER BY anchor_rank
LIMIT 10;







-- Q6: reorder rate by order number - does a buying habit form as customers place more orders?
SELECT
    o.order_number,
    COUNT(*) AS total_orders,
    SUM(t.total_items) AS total_items,
    SUM(t.reordered_items) AS reordered_items,
    ROUND(SUM(t.reordered_items) / SUM(t.total_items) * 100, 2) AS reorder_rate_pct
FROM (
    SELECT order_id,
           COUNT(*) AS total_items,
           SUM(reordered) AS reordered_items
    FROM order_products_all
    GROUP BY order_id
) AS t
JOIN orders_clean AS o
    ON t.order_id = o.order_id
GROUP BY o.order_number
ORDER BY o.order_number;




















