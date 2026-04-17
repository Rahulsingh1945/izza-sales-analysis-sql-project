-- ================================
-- 1. Inspect Data
-- ================================
SELECT * FROM pizza_sales;


-- Find the Total number of Orders
SELECT 
	SUM(quantity) as total_order
FROM pizza_sales;

-- Find the total number of order
SELECT 
    LEFT(pizza_name, LENGTH(pizza_name) - 2) AS pizza_name_clean,
    COUNT(*) AS total_orders
FROM pizza_sales
GROUP BY pizza_name_clean
ORDER BY total_orders DESC;

--




























