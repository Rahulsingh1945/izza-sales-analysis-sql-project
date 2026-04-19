--Which pizza size drives highest revenue
SELECT 
    CASE 
        WHEN EXTRACT(DOW FROM TO_DATE(order_date, 'DD-MM-YYYY')) IN (0,6) 
        THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    pizza_size, 
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY day_type, pizza_size
ORDER BY day_type, total_revenue DESC;

--What time of day to increase staffing
SELECT 
    EXTRACT(HOUR FROM order_time::time) AS order_hour,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY order_hour
ORDER BY total_orders DESC;

--High sales but low repeat orders
WITH customer_orders AS (
    SELECT 
        pizza_category,
        order_id
    FROM pizza_sales
),

category_sales AS (
    SELECT 
        pizza_category,
        COUNT(order_id) AS total_orders
    FROM customer_orders
    GROUP BY pizza_category
),

repeat_orders AS (
    SELECT 
        pizza_category,
        COUNT(order_id) AS repeat_orders
    FROM (
        SELECT 
            pizza_category,
            order_id
        FROM pizza_sales
        GROUP BY pizza_category, order_id
        HAVING COUNT(*) > 1
    ) t
    GROUP BY pizza_category
)

SELECT 
    cs.pizza_category,
    cs.total_orders,
    COALESCE(ro.repeat_orders, 0) AS repeat_orders,
    ROUND(
        COALESCE(ro.repeat_orders, 0) * 100.0 / cs.total_orders, 
        2
    ) AS repeat_percentage

FROM category_sales cs
LEFT JOIN repeat_orders ro
    ON cs.pizza_category = ro.pizza_category

ORDER BY repeat_percentage ASC;











