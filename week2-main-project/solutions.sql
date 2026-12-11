-- Week 2 – SQL for Data Analysis
-- Main table: sales
-- Run schema.sql and import the CSV before running these queries.

-- 1. Display every column and row.
SELECT *
FROM sales;


-- 2. Display selected columns.
SELECT order_id, customer_name, category, total_price
FROM sales;


-- 3. Find orders in the Electronics category.
SELECT *
FROM sales
WHERE category = 'Electronics';


-- 4. South-region orders with total price above 10,000.
SELECT *
FROM sales
WHERE region = 'South'
  AND total_price > 10000;


-- 5. Orders placed between 1 January and 31 March 2025.
SELECT *
FROM sales
WHERE order_date BETWEEN '2025-01-01' AND '2025-03-31';


-- 6. Show the 10 highest-value orders.
SELECT *
FROM sales
ORDER BY total_price DESC
LIMIT 10;


-- 7. Calculate total revenue.
SELECT SUM(total_price) AS total_revenue
FROM sales;


-- 8. Calculate average order value.
-- Each row in this dataset represents one order.
SELECT AVG(total_price) AS average_order_value
FROM sales;


-- 9. Calculate revenue for each category.
SELECT category,
       SUM(total_price) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;


-- 10. Show order count, revenue, and average order value for each region.
SELECT region,
       COUNT(*) AS number_of_orders,
       SUM(total_price) AS total_revenue,
       AVG(total_price) AS average_order_value
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;


-- 11. Rank customers by total spending.
-- In this sample, each customer appears once.
SELECT customer_name,
       COUNT(*) AS number_of_orders,
       SUM(total_price) AS total_spending
FROM sales
GROUP BY customer_name
ORDER BY total_spending DESC
LIMIT 10;


-- 12. Show categories whose revenue is above 500,000.
-- WHERE filters rows before grouping; HAVING filters groups after grouping.
SELECT category,
       SUM(total_price) AS total_revenue
FROM sales
GROUP BY category
HAVING SUM(total_price) > 500000
ORDER BY total_revenue DESC;


-- 13. Find orders above the overall average order value.
-- The inner SELECT calculates the average.
-- The outer SELECT finds orders greater than that average.
SELECT *
FROM sales
WHERE total_price > (
    SELECT AVG(total_price)
    FROM sales
)
ORDER BY total_price DESC;


-- 14. Categorise each order using CASE.
-- These High/Medium/Low limits are practice thresholds for this exercise.
SELECT order_id,
       customer_name,
       total_price,
       CASE
           WHEN total_price >= 20000 THEN 'High'
           WHEN total_price >= 10000 THEN 'Medium'
           ELSE 'Low'
       END AS order_size
FROM sales
ORDER BY total_price DESC;


-- 15. JOIN exercise: compare actual category revenue with example targets.
-- Run join_practice_setup.sql first to create and populate category_targets.
SELECT s.category,
       SUM(s.total_price) AS actual_revenue,
       t.target_revenue,
       SUM(s.total_price) - t.target_revenue AS difference,
       CASE
           WHEN SUM(s.total_price) >= t.target_revenue THEN 'Target met'
           ELSE 'Below target'
       END AS target_status
FROM sales AS s
JOIN category_targets AS t
  ON s.category = t.category
GROUP BY s.category, t.target_revenue
ORDER BY actual_revenue DESC;
