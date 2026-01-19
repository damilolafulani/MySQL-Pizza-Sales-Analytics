-- ---------------------------------------------------------------------------
-- ------------------ TDI WEEK 3 PROJECT -------------------------------------

-- 1. How many orders were placed each month in 2015? Return the results 
-- as a list that includes the month number, the month name, and the 
-- total number of orders. Sort the results by month number. 

SELECT date,
	MONTHNAME(date) AS month_name
FROM orders;

ALTER TABLE orders
ADD COLUMN month_name VARCHAR(15);

UPDATE orders
SET month_name = monthname(date);

ALTER TABLE orders
ADD COLUMN month_number INT;

UPDATE orders
SET month_number = SUBSTRING(date, 6, 2);

SELECT month_number, month_name, COUNT(order_id) AS total_order
FROM orders
GROUP BY month_number, month_name
ORDER BY month_number;

-- 2. Concatenate the name and category from the pizza_types table into 
-- a single column in the format "Name (Category)".

SELECT CONCAT(name, " - ", category) AS `Name (category)`
FROM pizza_types;

-- 3. List all orders placed between 11:00 AM and 3:00 PM in February, 
-- including the pizza name, quantity ordered, date, and time of the order. 

SELECT o.date, o.time, od.pizza_id, od.quantity
FROM orders AS O
JOIN order_details AS od
ON O.order_id = od.order_id
WHERE month_name = 'February' AND time BETWEEN '11:00:00' AND '15:00:00';

-- 4. List all pizzas with their type, size, name, category, and price where the 
-- price is higher than the average price of all pizzas in the dataset.

SELECT 
		p.pizza_id, p.size, p.price, 
        pt.name, pt.category
FROM pizzas AS p
JOIN pizza_types AS pt
ON p.pizza_type_id = pt.pizza_type_id
WHERE p.price > (
					SELECT AVG(price)
                    FROM pizzas);

-- 5. List the top 5 orders where the total quantity ordered is greater 
-- than the average quantity per order. Rank in descending order. 

SELECT order_id, SUM(quantity) AS total_order
FROM order_details
GROUP BY order_id
HAVING total_order > ( SELECT AVG(quantity)
					   FROM order_details)
ORDER BY total_order DESC
LIMIT 5;

-- 6. List the pizza_type_id, name (from pizzas table), and a human-readable 
-- size_category (e.g., 'Small', 'Medium') for all pizzas in the pizzas table. 

SELECT p.pizza_type_id, p.price, pt.name,
CASE
	WHEN size = 'S' THEN 'Small'
    WHEN size = 'M' THEN 'Medium'
    WHEN size = 'L' THEN 'Large'
    WHEN size = 'XL' THEN 'Extra Large'
    WHEN size = 'XXL' THEN 'Extra Extra Large'
END AS sizes
FROM pizzas AS p
JOIN pizza_types AS pt
ON p.pizza_type_id = pt.pizza_type_id;

-- List the order_id, pizza_type_id, size, total revenue, and a value_label 
-- ('High Value' or 'Standard') for all orders. Calculate revenue using 
-- quantity and price. → revenue above $50 is High value. 

SELECT od.order_id, p.pizza_type_id, p.size, od.quantity, p.price*od.quantity AS revenue,
	CASE
		WHEN p.price * od.quantity > 50 THEN 'High value'
        ELSE 'Standard'
	END AS value_label
FROM pizzas AS p
JOIN order_details AS od
ON p.pizza_id = od.pizza_id;

-- 8. Use a CTE to calculate the total revenue per pizza type and sort by the 
-- total revenue. 

WITH total_revenue AS (
	SELECT p.pizza_id, ROUND(SUM(p.price*od.quantity), 2) AS revenue
	FROM pizzas AS p
	JOIN order_details AS od
	ON p.pizza_id = od.pizza_id
	GROUP BY p.pizza_id
	ORDER BY revenue
)
SELECT *
FROM total_revenue;

SELECT pt.category, SUM(p.price * od.quantity) AS revenue
FROM pizzas AS p
JOIN pizza_types AS pt
ON p.pizza_type_id = pt.pizza_type_id
JOIN order_details AS od
ON p.pizza_id = od.pizza_id
GROUP BY pt.category
ORDER BY revenue DESC;

SELECT p.pizza_id, COUNT(od.quantity) AS units_sold
FROM pizzas AS p
JOIN order_details AS od
ON p.pizza_id = od.pizza_id
GROUP BY p.pizza_id
HAVING units_sold > 100
ORDER BY units_sold DESC;

WITH units_sold AS(
	SELECT p.pizza_id, COUNT(od.quantity) AS units
	FROM pizzas AS p
	JOIN order_details AS od
	ON p.pizza_id = od.pizza_id
	GROUP BY p.pizza_id
    ORDER BY units DESC
)
SELECT *
FROM units_sold
WHERE units > 100;

SELECT *
FROM pizza_types
WHERE ingredients LIKE '%Mushrooms%';



