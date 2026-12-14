# Week 1 Day 3 - SQL Aggregations

## Objective
Summarise retail sales data using SQL aggregate functions,
GROUP BY, HAVING and window functions.

## Tools Used
- SQL
- SQLite
- Python
- Git and GitHub

## Dataset
Synthetic retail sales dataset containing:
- 10 transactions
- 4 regions
- 3 product categories
- 3 months

## Queries Implemented

| Query | SQL Concept | Business KPI |
|---|---|---|
| Q1 | COUNT | Total transactions |
| Q2 | SUM | Total revenue |
| Q3 | AVG | Average transaction value |
| Q4 | MAX, MIN | Highest and lowest sales |
| Q5 | GROUP BY | Revenue by region |
| Q6 | GROUP BY | Revenue by category |
| Q7 | GROUP BY, STRFTIME | Monthly revenue |
| Q8 | HAVING | High-performing regions |
| Q9 | SUM OVER | Running revenue |

## Key Business Insights

- Total revenue: INR 102,000
- Total transactions: 10
- Average transaction value: INR 10,200
- Highest sale: INR 20,000
- Lowest sale: INR 3,000
- Best-performing region: North (INR 45,000)
- Best-performing category: Electronics (INR 65,000)
- Best-performing month: February (INR 36,000)
- Regions exceeding INR 20,000: North and South

## Concepts Learned

- Aggregate functions summarise multiple records.
- GROUP BY creates group-level summaries.
- WHERE filters records before aggregation.
- HAVING filters groups after aggregation.
- Window functions calculate values without collapsing rows.

## Testing

All queries were executed and validated using Python's
built-in SQLite module with an in-memory database.

Final Result: 9/9 queries passed (100%).

## Deliverable
queries_day3.sql

