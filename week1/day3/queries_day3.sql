-- Week 1 Day 3 - SQL Aggregations
-- Cynaris Data Analyst Internship
-- Author: Harinand
-- Database: SQLite

-- Create sample retail sales table
DROP TABLE IF EXISTS temp.sales;

CREATE TEMP TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    sale_date DATE NOT NULL,
    region TEXT NOT NULL,
    category TEXT NOT NULL,
    amount DECIMAL(10,2) NOT NULL
);

INSERT INTO sales VALUES
(1, '2026-01-05', 'North', 'Electronics', 15000),
(2, '2026-01-12', 'South', 'Furniture', 8000),
(3, '2026-01-20', 'West', 'Electronics', 12000),
(4, '2026-02-03', 'East', 'Office Supplies', 3000),
(5, '2026-02-10', 'North', 'Furniture', 10000),
(6, '2026-02-15', 'South', 'Electronics', 18000),
(7, '2026-02-25', 'West', 'Office Supplies', 5000),
(8, '2026-03-05', 'East', 'Furniture', 7000),
(9, '2026-03-12', 'North', 'Electronics', 20000),
(10, '2026-03-20', 'South', 'Office Supplies', 4000);

-- Q1: Count total sales transactions
SELECT COUNT(*) AS total_transactions
FROM sales;

-- Q2: Calculate total revenue
SELECT SUM(amount) AS total_revenue
FROM sales;

-- Q3: Calculate average transaction value
SELECT ROUND(AVG(amount), 2) AS average_sale
FROM sales;

-- Q4: Find highest and lowest sales
SELECT MAX(amount) AS highest_sale,
       MIN(amount) AS lowest_sale
FROM sales;

-- Q5: Calculate total revenue by region
SELECT region,
       SUM(amount) AS total_revenue
FROM sales
GROUP BY region
ORDER BY total_revenue DESC;

-- Q6: Calculate total revenue by category
SELECT category,
       SUM(amount) AS total_revenue
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- Q7: Calculate monthly revenue
SELECT STRFTIME('%Y-%m', sale_date) AS month,
       SUM(amount) AS monthly_revenue
FROM sales
GROUP BY STRFTIME('%Y-%m', sale_date)
ORDER BY month;

-- Q8: Identify regions with revenue above 20000
SELECT region,
       SUM(amount) AS total_revenue
FROM sales
GROUP BY region
HAVING SUM(amount) > 20000
ORDER BY total_revenue DESC;

-- Q9: Calculate running revenue using a window function
SELECT sale_id,
       sale_date,
       region,
       amount,
       SUM(amount) OVER (
           ORDER BY sale_date, sale_id
           ROWS BETWEEN UNBOUNDED PRECEDING
           AND CURRENT ROW
       ) AS running_revenue
FROM sales
ORDER BY sale_date, sale_id;
