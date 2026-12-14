# Week 1 Day 4 - SQL Subqueries & CTEs

## Objective
Perform complex multi-step data analysis using subqueries,
correlated subqueries and Common Table Expressions (CTEs).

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

| Query | SQL Concept | Business Application |
|---|---|---|
| Q1 | Non-correlated subquery | Above-average sales |
| Q2 | Correlated subquery | Highest sale per region |
| Q3 | Nested subquery | Above-average regional revenue |
| Q4 | Single CTE | Simplify nested subquery |
| Q5 | Chained CTEs | Regional performance comparison |
| Q6 | EXISTS | Regions with high-value sales |
| Q7 | IN | Alternative to EXISTS |

## Key Business Insights

- Overall average sale: INR 10,200
- Above-average transactions: 4
- Average regional revenue: INR 25,500
- North revenue: INR 45,000
- South revenue: INR 30,000
- North exceeded regional average by INR 19,500
- South exceeded regional average by INR 4,500
- North and South recorded sales above INR 15,000

## Highest Sale per Region

| Region | Highest Sale (INR) |
|---|---:|
| North | 20,000 |
| South | 18,000 |
| West | 12,000 |
| East | 7,000 |

## Concepts Learned

- Non-correlated subqueries can execute independently.
- Correlated subqueries reference the outer query.
- CTEs define named result sets using the WITH clause.
- Multiple CTEs simplify multi-step analysis.
- EXISTS checks whether a subquery returns any rows.
- IN checks whether a value belongs to a set of values.
- Performance depends on the database engine, indexes
  and execution plan.

## Testing

All queries were executed using Python's built-in SQLite
module with an in-memory database.

- Final Result: 7/7 queries passed (100%).
- Nested subquery vs CTE: MATCH.
- EXISTS vs IN: MATCH.

## Stretch Tasks

Implemented EXISTS and IN to solve the same business
question and verified that both returned identical results
for the sample dataset.

## Deliverable

queries_day4.sql
