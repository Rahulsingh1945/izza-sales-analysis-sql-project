CREATE TABLE pizza_sales (
    pizza_id INT,
    order_id INT,
    pizza_name_id VARCHAR(50),
    quantity INT,
    order_date TEXT,
    order_time TIME,
    unit_price NUMERIC(6,2),
    total_price NUMERIC(8,2),
    pizza_size VARCHAR(5),
    pizza_category VARCHAR(20),
    pizza_ingredients TEXT,
    pizza_name VARCHAR(100)
);


INSERT INTO pizza_sales
SELECT
    pizza_id,
    order_id,
    pizza_name_id,
    quantity,
    CASE 
        WHEN order_date LIKE '%-%-%' AND order_date ~ '[A-Za-z]'
            THEN TO_DATE(order_date, 'DD-Mon-YY')
        ELSE TO_DATE(order_date, 'DD-MM-YYYY')
    END,
    order_time,
    unit_price,
    total_price,
    pizza_size,
    pizza_category,
    pizza_ingredients,
    pizza_name
FROM pizza_sales;


COPY pizza_sales
FROM 'C:\project list\Pizza Sales\pizza_sales.csv'
DELIMITER ','
CSV HEADER;









































































CREATE TABLE pizza_sales (
    pizza_id INT,
    order_id INT,
    pizza_name_id VARCHAR(50),
    quantity INT,
    order_date DATE,
    order_time TIME,
    unit_price NUMERIC(6,2),
    total_price NUMERIC(8,2),
    pizza_size VARCHAR(5),
    pizza_category VARCHAR(20),
    pizza_ingredients TEXT,
    pizza_name VARCHAR(100)
);