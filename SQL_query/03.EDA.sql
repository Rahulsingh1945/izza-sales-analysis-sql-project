-- ================================
-- 1. Inspect Data
-- ================================
SELECT * FROM pizza_sales;



-- ================================
-- 2. First & Last Order
-- ================================
SELECT 
    MIN(order_date_clean) AS first_order,
    MAX(order_date_clean) AS last_order
FROM pizza_sales;


-- ================================
-- 3. Orders by Day of Week
-- ================================
SELECT 
    TRIM(TO_CHAR(order_date_clean, 'Day')) AS day,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY day
ORDER BY total_orders DESC;


-- ================================
-- 4. Revenue by Day
-- ================================
SELECT 
    TRIM(TO_CHAR(order_date_clean, 'Day')) AS day,
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY day
ORDER BY total_revenue DESC;


-- ================================
-- 5. Orders by Hour
-- ================================
SELECT 
    EXTRACT(HOUR FROM order_time::TIME) AS hour,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY hour
ORDER BY hour;


-- ================================
-- 6. Revenue by Hour
-- ================================
SELECT 
    EXTRACT(HOUR FROM order_time::TIME) AS hour,
    SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY hour
ORDER BY hour;


-- ================================
-- 7. Orders by Month
-- ================================
SELECT 
    EXTRACT(MONTH FROM order_date_clean) AS month,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY month
ORDER BY month;







