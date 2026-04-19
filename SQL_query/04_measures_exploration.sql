-- ================================
-- 1. Inspect Data
-- ================================
SELECT * FROM pizza_sales;


-- Find the Total number of Orders
SELECT 
	SUM(quantity) as total_order
FROM pizza_sales;

-- Find the total number of pizza
SELECT 
    LEFT(pizza_name, LENGTH(pizza_name) - 2) AS pizza_name_clean,
    COUNT(*) AS total_orders
FROM pizza_sales
GROUP BY pizza_name_clean
ORDER BY total_orders DESC;

-- Find the average selling price for pizza sale
SELECT 
	AVG(unit_price) AS avg_price,
	MAX(unit_price) AS max_price,
	MIN(unit_price) AS min_price
FROM pizza_sales;

-- What is the total revenue generated for each type of pizza
SELECT 
	LEFT(pizza_name, LENGTH(pizza_name) - 2) AS pizza_name_clean,
	COUNT(quantity) AS total_pizza_order,
	COUNT(unit_price) AS total_pizza_price
FROM pizza_sales
GROUP BY pizza_name_clean
ORDER BY total_pizza_order DESC;
	
--order by size
SELECT 
	pizza_size, 
	COUNT(quantity) as quantity
FROM pizza_sales
GROUP by pizza_size
ORDER BY quantity;
















