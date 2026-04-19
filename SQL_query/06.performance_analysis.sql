--Top 5 Performers
SELECT 
    pizza_name,
    SUM(total_price) AS revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY revenue DESC
LIMIT 5;

--Bottom 5 Performers
SELECT 
    pizza_name,
    SUM(total_price) AS revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY revenue ASC
LIMIT 5;

--Category Performance
SELECT 
    pizza_category,
    SUM(quantity) AS total_qty,
    SUM(total_price) AS revenue
FROM pizza_sales
GROUP BY pizza_category
ORDER BY revenue DESC;

-- TOP 5 RUSH HOUR
SELECT 
    EXTRACT(HOUR FROM order_time) AS hour,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(total_price) AS revenue
FROM pizza_sales
GROUP BY hour
ORDER BY revenue DESC
LIMIT 5;

































































