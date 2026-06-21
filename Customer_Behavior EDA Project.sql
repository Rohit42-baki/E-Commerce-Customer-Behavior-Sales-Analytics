SELECT * FROM customer_schema.customer_behavior;


select order_id, count(*) as  unique_id
from customer_behavior 
group by order_id
having count(*) >1;

Select Sum(order_value_usd) as total_order_value
from customer_behavior 
order by total_order_value desc ;

Select order_value_usd,count(*)
from customer_behavior 
group by order_value_usd
having count(*) >1;


Select count(*) from  customer_behavior ;

SELECT 
    COUNT(*) AS total_rows,
    COUNT(order_id) AS non_null_orders,
    COUNT(order_value_usd) AS non_null_values
FROM customer_schema.customer_behavior;

Select customer_gender , sum(order_value_usd) as total_revenue
from customer_behavior 
group by customer_gender 
order by total_revenue desc ;

Select 
Sum(order_value_usd) as total_revenue ,
sum(distinct order_id) as total_orders,
avg(order_value_usd) as avg_revenue
from customer_behavior ;


Select product_category,
max(order_value_usd) as total_revenue
from customer_behavior 
group by product_category
order by total_revenue desc;

Select product_category,
sum(order_value_usd) as total_revenue
from customer_behavior 
group by product_category
order by total_revenue desc;



SELECT 
    payment_method,             -- Change this column name if it's different in your table
    COUNT(*) AS total_orders,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customer_schema.customer_behavior), 2) AS percentage_of_total
FROM customer_schema.customer_behavior
GROUP BY payment_method
ORDER BY total_orders DESC;

Select order_id,
avg(delivery_time_days) as avg_dl_time 
from customer_behavior
group by order_id
order by avg_dl_time desc ;

SELECT 
    CASE 
        WHEN delivery_time_days <= 2 THEN 'Fast (0-2 days)'
        WHEN delivery_time_days <= 5 THEN 'Standard (3-5 days)'
        ELSE 'Slow (6+ days)'
    END AS delivery_speed,
    AVG(customer_rating) AS average_rating,
    COUNT(*) AS order_count
FROM customer_behavior
GROUP BY 1;


Select product_category,
count(order_id) as total_orders,
sum(returned) as high_returned ,
ROUND(AVG(returned) * 100, 2) AS return_rate_percentage
from customer_behavior
group by product_category
order by high_returned desc;

SELECT 
    product_category,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) AS total_returns,
    ROUND(
        SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        2
    ) AS return_rate_percentage
FROM customer_schema.customer_behavior
GROUP BY product_category
ORDER BY return_rate_percentage DESC;	


CREATE OR REPLACE VIEW customer_schema.category_performance_summary AS
SELECT 
    product_category,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(order_value_usd), 2) AS total_revenue,
    ROUND(AVG(order_value_usd), 2) AS average_order_value,
    ROUND(AVG(customer_rating), 2) AS average_customer_rating,
    SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) AS total_returns,
    ROUND(
        SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        2
    ) AS return_rate_percentage
FROM customer_schema.customer_behavior
GROUP BY product_category
ORDER BY total_revenue DESC;

SELECT * FROM customer_schema.category_performance_summary;