-- ================================
-- 1. percentage _revenue
-- ================================

WITH order_by_day AS (
    SELECT 
        TRIM(TO_CHAR(order_date_clean, 'Day')) AS day,
        SUM(total_price) AS total_revenue
    FROM pizza_sales
    GROUP BY day
)

SELECT 
    day,
    total_revenue,
    ROUND(
        (total_revenue * 100.0) / SUM(total_revenue) OVER (), 
        2
    ) AS percentage_revenue
FROM order_by_day
ORDER BY total_revenue DESC;


--
SELECT * FROM pizza_sales


--revenue persentage per pizza size--
SELECT 
    pizza_size,
    SUM(total_price) AS revenue,
    ROUND(
        SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER (), 
        2
    ) AS revenue_percentage
FROM pizza_sales
GROUP BY pizza_size
ORDER BY revenue_percentage DESC;

--revenue persentage per pizza name--
SELECT 
    pizza_name,
    SUM(total_price) AS revenue,
    ROUND(
        SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER (), 
        2
    ) AS revenue_percentage
FROM pizza_sales
GROUP BY pizza_name
ORDER BY revenue DESC
LIMIT 10;


--
SELECT 
    pizza_category,
    SUM(quantity) AS total_qty,
    SUM(total_price) AS revenue,
    ROUND(SUM(quantity) * 100.0 / SUM(SUM(quantity)) OVER (), 2) AS qty_pct,
    ROUND(SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER (), 2) AS revenue_pct
FROM pizza_sales
GROUP BY pizza_category
ORDER BY revenue_pct DESC;




