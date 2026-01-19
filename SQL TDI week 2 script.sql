-- -------------------------------------------------------------
-- ------- TDI SQL WEEK 2 PROJECT ------------------------------

-- -------------------- BASIC QUERIES --------------------------
-- 1. Retrieve all columns from the orders table and sort the
-- result by date in ascending order

SELECT *
FROM orders
ORDER BY date ASC;

-- 2. Find all orders placed on or before June 30

SELECT *
FROM orders
WHERE date <= '2015-06-30';

-- 3. Identify all orders where the time is between 3PM & 7PM

SELECT *
FROM orders
WHERE time BETWEEN '15:00:00' AND '19:00:00';

-- ---------------------------------------------------------------------
-- ------------- FILTERING AND SORTING ---------------------------------

-- 4. FInd all rows in the order_details table where the quantity is greater than 2
SELECT *
FROM order_details
WHERE quantity > 2;

-- 5. Sort the order_details table by quantity in descending order and return the top 10 rows
SELECT *
FROM order_details
ORDER BY quantity DESC
LIMIT 10;

-- ----------------------------------------------------------------------------
-- ---------------- AGGREGATI0N -----------------------------------------------

-- 6. Calculate the total quantity ordered for each order_id and return the ------
-- results sorted by total quantity in descending order
SELECT DISTINCT(order_id), 
		SUM(quantity) AS total_quantity
FROM order_details
GROUP BY order_id
ORDER BY total_quantity DESC;

-- 7. Find pizzas that have been ordered more than 10 times in total
SELECT pizza_id, COUNT(pizza_id) AS total_orders
FROM order_details
GROUP BY pizza_id
HAVING total_orders > 10
ORDER BY total_orders DESC;

-- 8. Compute the average price fro each pizza size and return the result

SELECT DISTINCT(size), ROUND(AVG(price), 2) AS average_price
FROM pizzas
GROUP BY size;

-- -------------------------------------------------------------------------
-- -------------------- JOINS ----------------------------------------------

-- 9. Join the orders and order_details tables to retrieve the order_id, date, 
-- time, pizza_id and quantity for all orders

SELECT o.order_id, o.date, o.time, 
		od.pizza_id, od.quantity
FROM orders AS o
JOIN order_details AS od
ON o.order_id = od.order_id;

-- 10. Join the pizzas and pizza_type tables to list the name and category of each pizza
SELECT p.pizza_id, p.size, pt.name, pt.category
FROM pizzas AS p
JOIN pizza_types AS pt
ON p.pizza_type_id = pt.pizza_type_id;

-- ----------------------------------------------------------------------------
-- ------- ADVANCED FILTERING AND AGGREGATION ---------------------------------

-- 11. Identify all orders placed during lunch hours on any date
-- Assuming lunch is between the hours of 1PM and 3PM
SELECT 
		o.order_id, o.date, o.time,
        od.pizza_id, od.quantity
FROM orders AS o
JOIN order_details AS od
ON o.order_id = od.order_id
WHERE o.time BETWEEN '13:00:00' AND '15:00:00';

-- 12. Group the pizzas by size and calculate the total revenue generated for each size

SELECT DISTINCT(p.size), ROUND(SUM(p.price) * COUNT(od.quantity), 2) AS total_revenue
FROM pizzas AS p
JOIN order_details AS od
ON p.pizza_id = od.pizza_id
GROUP BY p.size;

-- 13. Determine the minimum and maximum price for each pizza size in a single query
SELECT DISTINCT(size), MAX(price), MIN(price)
FROM pizzas
GROUP BY size;

-- ----------------------------------------------------------------------------------
-- ---------- SORTING AND COMBINING RESULTS -----------------------------------------

-- 14. Sort the order_details table by order_id and then by quantity in descending order 
--  and return the first ten rows

SELECT *
FROM order_details
ORDER BY order_id DESC, quantity DESC
LIMIT 10;

-- 15. Retrieve pizza_id, count the number of sales and calculate the total revenue for
-- each pizza. Include only pizzas with more than 20 sales and sort the results by 
-- total revenue in descending order

SELECT 
		p.pizza_id, 
        COUNT(od.order_details_id) AS total_sales,
        ROUND(SUM(p.price * od.quantity), 2) AS total_revenue
FROM pizzas AS p
JOIN order_details AS od
ON p.pizza_id = od.pizza_id
GROUP BY p.pizza_id
HAVING total_sales > 20
ORDER BY total_revenue DESC;

--------------- END --------------------------------------------------
