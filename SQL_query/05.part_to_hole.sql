-- ================================
-- 8. percentage _revenue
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

-- ================================
-- 2. total no of pizza
-- ================================
SELECT 
	DISTINCT pizza_name_id,
	SUM(quantity)
FROM pizza_sales
GROUP BY pizza_name_id;















