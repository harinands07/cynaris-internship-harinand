-- Week 1 Day 2: SQL Joins
-- Cynaris Data Analytics Internship

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;

-- Create relational dataset

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    amount REAL
);

INSERT INTO customers VALUES
    (1, 'Arun', 'Chennai'),
    (2, 'Priya', 'Bangalore'),
    (3, 'Rahul', 'Kochi'),
    (4, 'Meera', 'Mumbai');

INSERT INTO orders VALUES
    (101, 1, 5000),
    (102, 1, 3000),
    (103, 2, 7000),
    (104, 5, 2000);

-- Query 1: INNER JOIN
-- Return customers with matching orders.

SELECT c.customer_name, o.order_id, o.amount
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;

-- Query 2: LEFT JOIN
-- Include customers who have not placed orders.

SELECT c.customer_name, o.order_id, o.amount
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id;

-- Query 3: RIGHT JOIN
-- Include orders without matching customer records.

SELECT c.customer_name, o.order_id, o.amount
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id;

-- Query 4: FULL OUTER JOIN
-- Include matched and unmatched records from both tables.

SELECT c.customer_name, o.order_id, o.amount
FROM customers AS c
FULL OUTER JOIN orders AS o
    ON c.customer_id = o.customer_id;

-- Query 5: Demonstrate repeated customer rows.
-- Arun appears twice because he has two orders.
-- This is a valid one-to-many relationship.

SELECT c.customer_id, c.customer_name
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;

-- Query 6: Remove repeated customer records
-- when only unique customers are required.

SELECT DISTINCT c.customer_id, c.customer_name
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;

-- Query 7: Aggregate orders to one row per customer.
-- Preserve total sales without losing order information.

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS order_count,
    COALESCE(SUM(o.amount), 0) AS total_sales
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

-- Create employee dataset for self-join.

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    manager_id INTEGER
);

INSERT INTO employees VALUES
    (1, 'Anil', NULL),
    (2, 'Divya', 1),
    (3, 'Kiran', 1),
    (4, 'Sneha', 2),
    (5, 'Vijay', 2);

-- Query 8: SELF JOIN
-- Match employees with their managers.

SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id;

-- Query 9: Stretch goal
-- Identify customers who have never placed orders.

SELECT c.customer_id, c.customer_name
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Query 10: Stretch goal
-- Identify orders with missing customer records.

SELECT o.order_id, o.customer_id, o.amount
FROM orders AS o
LEFT JOIN customers AS c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
