import sqlite3
from pathlib import Path

import pandas as pd

conn = sqlite3.connect(":memory:")
cursor = conn.cursor()

cursor.execute("""
CREATE TABLE sales (
    id INTEGER PRIMARY KEY,
    product TEXT,
    region TEXT,
    amount DECIMAL(10,2),
    sale_date DATE,
    quantity INTEGER,
    discount DECIMAL(4,2)
)
""")

cursor.executemany(
    "INSERT INTO sales VALUES (?,?,?,?,?,?,?)",
    [
        (1, "Laptop", "North", 85000, "2026-01-15", 2, 0.05),
        (2, "Phone", "South", 45000, "2026-02-20", 5, 0.10),
        (3, "Tablet", "East", 32000, "2026-01-28", 3, 0.00),
        (4, "Laptop", "West", 85000, "2026-03-10", 1, 0.15),
        (5, "Phone", "North", 45000, "2026-02-05", 4, 0.05),
        (6, "Headphones", "South", 8000, "2026-03-15", 10, 0.00),
        (7, "Tablet", "North", 32000, "2026-04-01", 2, 0.08),
        (8, "Laptop", "East", 85000, "2026-01-20", 3, 0.10),
        (9, "Phone", "West", 45000, "2026-04-18", 6, 0.00),
        (10, "Headphones", "East", 8000, "2026-02-28", 8, 0.05),
        (11, "Tablet", "South", 32000, "2026-03-22", 1, 0.12),
        (12, "Laptop", "South", 85000, "2026-05-10", 2, None),
    ],
)

conn.commit()

# Query 1: Display all sales
q1 = pd.read_sql("SELECT * FROM sales", conn)

# Query 2: Select specific columns
q2 = pd.read_sql("SELECT product, amount FROM sales", conn)

# Query 3: Filter high-value sales
q3 = pd.read_sql("SELECT * FROM sales WHERE amount > 50000", conn)

# Query 4: AND operator
q4 = pd.read_sql(
    """
SELECT * FROM sales
WHERE region = 'North' AND product = 'Laptop'
""",
    conn,
)

# Query 5: OR operator
q5 = pd.read_sql(
    """
SELECT * FROM sales
WHERE region = 'North' OR region = 'South'
""",
    conn,
)

# Query 6: NOT operator
q6 = pd.read_sql(
    """
SELECT * FROM sales WHERE NOT region = 'West'
""",
    conn,
)

# Query 7: LIKE operator
q7 = pd.read_sql(
    """
SELECT * FROM sales WHERE product LIKE 'L%'
""",
    conn,
)

# Query 8: IN operator
q8 = pd.read_sql(
    """
SELECT * FROM sales WHERE product IN ('Phone', 'Tablet')
""",
    conn,
)

# Query 9: BETWEEN operator
q9 = pd.read_sql(
    """
SELECT * FROM sales WHERE amount BETWEEN 30000 AND 50000
""",
    conn,
)

# Query 10: IS NULL operator
q10 = pd.read_sql(
    """
SELECT * FROM sales WHERE discount IS NULL
""",
    conn,
)

# Display all query results
results = [q1, q2, q3, q4, q5, q6, q7, q8, q9, q10]

for number, result in enumerate(results, start=1):
    print(f"\nQuery {number}:")
    print(result.to_string(index=False))
    print(f"Rows returned: {len(result)}")

# Export Query 4 to CSV
output = Path(__file__).parent / "north_laptop_sales.csv"
q4.to_csv(output, index=False)

# Verify expected query results
expected = [12, 12, 4, 1, 7, 10, 4, 6, 6, 1]
assert [len(result) for result in results] == expected

print("\nAll 10 queries passed verification.")
print(f"CSV exported to: {output}")

conn.close()
