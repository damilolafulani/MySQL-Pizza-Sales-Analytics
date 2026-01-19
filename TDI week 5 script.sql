-- ---------------------------------------------------------------------------
-- ------------------ TDI WEEK 5 PROJECT -------------------------------------

-- 1. Calculate month-over-month revenue growth for the entire year. (Hint: 
-- (Current Month Revenue - Previous Month Revenue) / Previous Month Revenue). 
-- Display the results as a list of months, their revenue, and the growth percentage.
 
WITH monthly_revenue AS (
    SELECT MONTH(o.date) AS month,
           YEAR(o.date) AS year,
           ROUND(SUM(od.quantity * p.price),2) AS revenue
    FROM orders AS o
    JOIN order_details AS od
    ON o.order_id = od.order_id
    JOIN pizzas AS p
    ON od.pizza_id = p.pizza_id
    GROUP BY YEAR(o.date), MONTH(o.date)
),

revenue_with_growth AS (
    SELECT month,
           year,
           revenue,
           LAG(revenue) OVER (ORDER BY year, month) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT month,
       year,
       revenue,
       previous_month_revenue,
       ROUND(
         CASE 
            WHEN previous_month_revenue IS NOT NULL 
            THEN ((revenue - previous_month_revenue) / previous_month_revenue) * 100
            ELSE NULL
         END, 2
       ) AS growth_percentage
FROM revenue_with_growth
ORDER BY year, month;

-- 2. List all orders placed during breakfast hours (9:00 AM–11:00 AM) or 
-- afternoon lull hours (2:00 PM–5:00 PM), including the order ID, date, 
-- time, and name of the pizza ordered. 

SELECT o.order_id, o.date, o.time, pt.name AS pizza_name
FROM orders AS o
JOIN order_details AS od ON o.order_id = od.order_id
JOIN pizzas AS p ON od.pizza_id = p.pizza_id
JOIN pizza_types AS pt ON p.pizza_type_id = pt.pizza_type_id
WHERE (o.time BETWEEN '09:00:00' AND '11:00:00')
   OR (o.time BETWEEN '14:00:00' AND '17:00:00')
ORDER BY o.date, o.time;

-- 3. Find all pizzas where the ingredients field contains both "Pepperoni" and 
-- "Onions" but does not include "Mushrooms".

SELECT *
FROM pizza_types
WHERE LOWER(ingredients) LIKE '%pepperoni%'
  AND LOWER(ingredients) LIKE '%onions%'
  AND LOWER(ingredients) NOT LIKE '%mushrooms%';

SELECT *
FROM pizza_types
WHERE ingredients RLIKE '(?=.*Pepperoni)(?=.*Onions)'
  AND ingredients NOT RLIKE 'Mushrooms';

-- 4. Use ROW_NUMBER to rank orders by quantity growth month-over
-- month. Focus only on orders where the quantity increased compared to 
-- the previous month. 

WITH monthly_orders AS (
    SELECT o.order_id,
           YEAR(o.date) AS year,
           MONTH(o.date) AS month,
           SUM(od.quantity) AS total_quantity
    FROM orders AS o
    JOIN order_details AS od
    ON o.order_id = od.order_id
    GROUP BY o.order_id, year, month
),
quantity_growth AS (
    SELECT mo.*,
           LAG(total_quantity) OVER (PARTITION BY year ORDER BY month) AS prev_quantity,
           (total_quantity - LAG(total_quantity) OVER (PARTITION BY year ORDER BY month)) AS quantity_change
    FROM monthly_orders AS mo
),
increased_orders AS (
    SELECT *
    FROM quantity_growth
    WHERE quantity_change > 0
)
SELECT order_id, year, month, total_quantity, quantity_change,
       ROW_NUMBER() OVER (ORDER BY quantity_change DESC) AS rnk
FROM increased_orders;

-- ALTER TABLE orders
-- MODIFY date DATE;

-- 5. Create an index on the date column in the orders table and explain why it 
-- improves performance when filtering by date.

CREATE INDEX idx_orders_date
ON orders (date(10)); -- Indexes only the first 10 characters
-- An index acts like a sorted catalog that helps MySQL quickly locate relevant rows without scanning the whole table.
-- When you filter by date (e.g., WHERE date = '2024-03-26'), MySQL typically needs to scan the entire table to find 
-- matching rows—a full table scan, which can be slow for large datasets.

-- 6. What is the average revenue per order for customers who placed more 
-- than 5 orders?

SELECT o.order_id, 
       ROUND(AVG(od.quantity * p.price),2) AS avg_revenue_per_order
FROM orders AS o
JOIN order_details AS od
  ON o.order_id = od.order_id
JOIN pizzas AS p
  ON od.pizza_id = p.pizza_id
GROUP BY o.order_id
HAVING COUNT(o.order_id) > 5
ORDER BY avg_revenue_per_order DESC;

-- 7. Which pizza size has the highest average price per unit sold? 

SELECT p.size, ROUND(AVG(p.price),2) AS avg_price_per_unit
FROM order_details AS od
JOIN pizzas AS p
  ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY avg_price_per_unit DESC
LIMIT 1;

-- 8. How many unique ingredients are used across all pizzas? (Hint: Split the 
-- ingredients field into individual items and count distinct values). 

WITH RECURSIVE ingredient_split AS (
    SELECT SUBSTRING_INDEX(ingredients, ',', 1) AS ingredient,
           SUBSTRING_INDEX(ingredients, ',', -1) AS remaining
    FROM pizza_types
    UNION ALL
    SELECT SUBSTRING_INDEX(remaining, ',', 1),
           SUBSTRING_INDEX(remaining, ',', -1)
    FROM ingredient_split
    WHERE remaining LIKE '%,%'
)
SELECT COUNT(DISTINCT TRIM(ingredient)) AS unique_ingredients
FROM ingredient_split
WHERE ingredient != '';

-- 9. Create SQL views that summarize key metrics from the dataset. 
-- Total revenue generated. 

CREATE OR REPLACE VIEW total_revenue_view AS
SELECT SUM(od.quantity * p.price) AS total_revenue
FROM order_details AS od
JOIN pizzas AS p ON od.pizza_id = p.pizza_id;

-- 10. Top selling Pizza view

CREATE OR REPLACE VIEW top_selling_pizzas_view AS
SELECT pt.name AS pizza_name, 
       pt.category, 
       SUM(od.quantity) AS total_sold
FROM order_details AS od
JOIN pizzas AS p ON od.pizza_id = p.pizza_id
JOIN pizza_types AS pt ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.name, pt.category
ORDER BY total_sold DESC
LIMIT 10;

-- avg_revenue_per_order_view

CREATE OR REPLACE VIEW avg_revenue_per_order_view AS
SELECT o.order_id, 
       AVG(od.quantity * p.price) AS order_revenue
FROM order_details AS od
JOIN pizzas AS p ON od.pizza_id = p.pizza_id
JOIN orders AS o ON od.order_id = o.order_id
GROUP BY o.order_id;

-- monthly_revenue_growth_view

CREATE OR REPLACE VIEW monthly_revenue_growth_view AS
WITH monthly_revenue AS (
    SELECT YEAR(o.date) AS year, 
           MONTH(o.date) AS month,
           SUM(od.quantity * p.price) AS revenue
    FROM order_details AS od
    JOIN orders AS o ON od.order_id = o.order_id
    JOIN pizzas AS p ON od.pizza_id = p.pizza_id
    GROUP BY YEAR(o.date), MONTH(o.date)
),
revenue_growth AS (
    SELECT year,
           month,
           revenue,
           LAG(revenue) OVER (ORDER BY year, month) AS prev_month_revenue,
           ROUND(((revenue - LAG(revenue) OVER (ORDER BY year, month))
           / LAG(revenue) OVER (ORDER BY year, month)) * 100, 2) AS growth_percentage
    FROM monthly_revenue
)
SELECT * FROM monthly_revenue_growth_view;

-- high_value_customers_view

CREATE OR REPLACE VIEW high_value_customers_view AS
SELECT o.customer_id,
       COUNT(DISTINCT o.order_id) AS total_orders,
       SUM(od.quantity * p.price) AS total_spent
FROM order_details AS od
JOIN pizzas AS p ON od.pizza_id = p.pizza_id
JOIN orders AS o ON od.order_id = o.order_id
GROUP BY o.customer_id
HAVING total_orders > 5
ORDER BY total_spent DESC;


