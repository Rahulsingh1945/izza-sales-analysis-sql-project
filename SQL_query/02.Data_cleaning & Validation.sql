/* ================================
   DATA CLEANING & VALIDATION
   ================================ */

-- 1. NULL CHECK
SELECT 
    COUNT(*) AS total_rows,
    COUNT(pizza_id) AS pizza_id_count,
    COUNT(order_id) AS order_id_count,
    COUNT(pizza_name_id) AS pizza_name_id_count,
    COUNT(quantity) AS quantity_count,
    COUNT(order_date) AS order_date_count,
    COUNT(order_time) AS order_time_count,
    COUNT(unit_price) AS unit_price_count,
    COUNT(total_price) AS total_price_count,
    COUNT(pizza_size) AS pizza_size_count,
    COUNT(pizza_category) AS pizza_category_count
FROM pizza_sales;


/* ================================
   PRICING VALIDATION
   ================================ */

-- 2. Check total_price consistency
SELECT *
FROM pizza_sales
WHERE total_price <> quantity * unit_price;


/* ================================
   RAW DATA PREVIEW
   ================================ */

-- 3. Quick look at data
SELECT * 
FROM pizza_sales
LIMIT 10;


/* ================================
   DUPLICATE CHECKS
   ================================ */

-- 4. Check duplicate pizza_id (Primary Key)
SELECT pizza_id, COUNT(*)
FROM pizza_sales
GROUP BY pizza_id
HAVING COUNT(*) > 1;


-- 5. Check full row duplicates
SELECT 
    pizza_id, order_id, pizza_name_id, quantity,
    order_date, order_time, unit_price, total_price,
    pizza_size, pizza_category, pizza_ingredients, pizza_name,
    COUNT(*) AS duplicate_count
FROM pizza_sales
GROUP BY 
    pizza_id, order_id, pizza_name_id, quantity,
    order_date, order_time, unit_price, total_price,
    pizza_size, pizza_category, pizza_ingredients, pizza_name
HAVING COUNT(*) > 1;


-- 6. Logical duplicates (same order + same pizza)
SELECT 
    order_id,
    pizza_name_id,
    COUNT(*) AS occurrence_count
FROM pizza_sales
GROUP BY order_id, pizza_name_id
HAVING COUNT(*) > 1;



-- ================================
-- 7. Fix Date Column 
-- ================================
ALTER TABLE pizza_sales
ADD COLUMN IF NOT EXISTS order_date_clean DATE;

UPDATE pizza_sales
SET order_date_clean = TO_DATE(order_date, 'DD-MM-YYYY')
WHERE order_date_clean IS NULL;






