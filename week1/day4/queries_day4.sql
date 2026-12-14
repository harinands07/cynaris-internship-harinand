-- Week 1 Day 4 - SQL Subqueries & CTEs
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

-- Q1: Non-correlated subquery
-- Find transactions above the overall average sale

SELECT sale_id, region, category, amount
FROM sales
WHERE amount > (
    SELECT AVG(amount)
    FROM sales
)
ORDER BY amount DESC;

-- Q2: Correlated subquery
-- Find the highest-value transaction in each region

SELECT s1.region, s1.sale_id, s1.amount
FROM sales AS s1
WHERE s1.amount = (
    SELECT MAX(s2.amount)
    FROM sales AS s2
    WHERE s2.region = s1.region
)
ORDER BY s1.region, s1.sale_id;

-- Q3: Nested subquery
-- Find regions with above-average regional revenue

SELECT region, SUM(amount) AS total_revenue
FROM sales
GROUP BY region
HAVING SUM(amount) > (
    SELECT AVG(regional_revenue)
    FROM (
        SELECT SUM(amount) AS regional_revenue
        FROM sales
        GROUP BY region
    ) AS regional_totals
)
ORDER BY total_revenue DESC;

-- Q4: Rewrite Q3 using a CTE

WITH regional_sales AS (
    SELECT region, SUM(amount) AS total_revenue
    FROM sales
    GROUP BY region
)
SELECT region, total_revenue
FROM regional_sales
WHERE total_revenue > (
    SELECT AVG(total_revenue)
    FROM regional_sales
)
ORDER BY total_revenue DESC;

-- Q5: Chain two CTEs
-- Compare regional revenue against average regional revenue

WITH regional_sales AS (
    SELECT region, SUM(amount) AS total_revenue
    FROM sales
    GROUP BY region
),
regional_average AS (
    SELECT AVG(total_revenue) AS average_revenue
    FROM regional_sales
)
SELECT r.region,
       r.total_revenue,
       a.average_revenue,
       r.total_revenue - a.average_revenue AS difference
FROM regional_sales AS r
CROSS JOIN regional_average AS a
WHERE r.total_revenue > a.average_revenue
ORDER BY r.total_revenue DESC;

-- Q6: Stretch task - EXISTS
-- Find regions with at least one sale above 15000

SELECT DISTINCT s1.region
FROM sales AS s1
WHERE EXISTS (
    SELECT 1
    FROM sales AS s2
    WHERE s2.region = s1.region
      AND s2.amount > 15000
)
ORDER BY s1.region;

-- Q7: Stretch task - IN
-- Solve the same business question using IN

SELECT DISTINCT region
FROM sales
WHERE region IN (
    SELECT region
    FROM sales
    WHERE amount > 15000
)
ORDER BY region;
