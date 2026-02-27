---
tags: [sql, data-analyst, query, database]
type: reference
topic: SQL
---

# 🗄️ SQL Basics

📍 **Course Sections:** 44 (SQL in One Hour)

> [!info] 📎 Official Reference
> [SQL Tutorial — W3Schools](https://www.w3schools.com/sql/) *(the same resource referenced in the course)*

> [!note] 🎬 What Jed Shows — Section 44 (SQL in One Hour)
> Jed uses **W3Schools Try SQL** as the live editor throughout (w3schools.com/sql/trymysql.asp — no setup needed). He types queries on the left, results appear on the right instantly. Every query in this note comes directly from that environment so you can follow along and run them yourself.
>
> His workflow throughout: write the query → run it → break it on purpose to understand the error → fix it. He also uses ChatGPT mid-section to generate and explain queries — *"this is the workflow you'll actually use day to day as an analyst — you don't need to memorise syntax when you can describe what you want in plain English and verify the output."*

🔗 Related: [[AI & ChatGPT]] · [[Core Tableau Concepts]]

---

## What is SQL?
SQL (Structured Query Language) is used to extract, transform, and query data from databases.
**The core idea:** Input (raw data) → You (SQL) → Output (processed data for analysis/visualisations).

> [!tip] Syntax varies slightly between platforms (MySQL, SQL Server, BigQuery, Oracle) — same concepts, minor differences like quote style or function names.

---

## Core Query Structure

```sql
SELECT
    field1,
    field2
FROM table_name
WHERE condition
GROUP BY field1
ORDER BY field1 ASC;
```

> Always use indentation for readability. Read it as: *"Give me these fields, from this table, where this is true, grouped by this, sorted by this."*

---

## Quick Reference

### SELECT — Choose Fields
```sql
SELECT CustomerName, City FROM Customers;   -- specific fields
SELECT * FROM Customers;                    -- all fields
SELECT TOP 5 * FROM Customers;              -- first 5 rows (SQL Server)
SELECT * FROM Customers LIMIT 5;            -- first 5 rows (MySQL/BigQuery)
```

### WHERE — Filter Rows
```sql
WHERE Country = 'Germany'
WHERE Age > 25 AND City = 'Berlin'
WHERE Age > 25 OR City = 'London'
WHERE Year BETWEEN 2015 AND 2017
WHERE Name LIKE '%smith%'                   -- wildcard search
```

### ORDER BY — Sort Results
```sql
ORDER BY CustomerName ASC    -- A → Z (default)
ORDER BY CustomerName DESC   -- Z → A
ORDER BY Age DESC, Name ASC  -- multiple sort fields
```

### Aggregate Functions
```sql
SELECT SUM(Quantity) AS TotalQty FROM Orders;
SELECT COUNT(*) AS RowCount FROM Orders;
SELECT AVG(Price) AS AvgPrice FROM Products;
SELECT MIN(Price), MAX(Price) FROM Products;
```

> [!warning] Rule: Every field in SELECT that is **not** an aggregate must appear in GROUP BY.

```sql
SELECT OrderID, SUM(Quantity) AS TotalQty
FROM Orders
GROUP BY OrderID;
```

### Aliases — Rename Output Columns
```sql
SELECT CustomerName AS Name, City AS Location FROM Customers;
```

### Comments
```sql
-- This is a single-line comment
/* This is a
   multi-line comment */
```

---

## JOINs

```sql
-- INNER JOIN: only matching rows from both tables
SELECT * FROM Orders
INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

-- LEFT JOIN: all rows from left table + matching from right
SELECT * FROM Orders
LEFT JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

-- RIGHT JOIN: all rows from right table + matching from left
-- FULL OUTER JOIN: all rows from both tables (nulls where no match)
```

| Join Type | Returns |
|---|---|
| INNER | Only rows with a match in both tables |
| LEFT | All left rows + matching right rows |
| RIGHT | All right rows + matching left rows |
| FULL OUTER | All rows from both sides |

---

## UNION — Stack Tables

```sql
-- UNION: removes duplicates
SELECT City FROM Customers
UNION
SELECT City FROM Suppliers;

-- UNION ALL: keeps duplicates
SELECT City FROM Customers
UNION ALL
SELECT City FROM Suppliers;
```

---

## Subqueries — Query Inside a Query
```sql
SELECT CustomerName
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID FROM Orders WHERE OrderAmount > 1000
);
```

---

## CASE — Conditional Logic (like IF)
```sql
SELECT OrderID,
    CASE
        WHEN Quantity > 100 THEN 'Large'
        WHEN Quantity > 50 THEN 'Medium'
        ELSE 'Small'
    END AS OrderSize
FROM Orders;
```

---

## Arithmetic Operators
```sql
SELECT Price, Price * 1.1 AS PriceWithTax FROM Products;
SELECT Price, Price - Discount AS FinalPrice FROM Products;
-- Operators: +  -  *  /  %
```

---

## SQL in Industry — Real-World Context

| Role | How They Use SQL |
|---|---|
| Data Analyst | Query databases to pull data into Tableau / Power BI |
| Data Engineer | Transform raw data into clean, usable tables |
| Data Scientist | Extract training data, run exploratory queries |
| Business Analyst | Pull ad hoc reports for stakeholders |

> [!tip] Use ChatGPT to write and debug SQL — see [[AI & ChatGPT]] for how to do this effectively.

---

## ⚠️ Common Mistakes

- Using AND when you need OR (e.g. `WHERE id = 1 AND id = 2` will return nothing — use OR)
- Forgetting GROUP BY when using aggregates — SQL will throw an error
- Confusing WHERE (filters rows before aggregation) vs HAVING (filters after aggregation)
- Syntax differences between platforms — always check the dialect you're using

---

## 🔗 Related Notes
- [[AI & ChatGPT]] — Use ChatGPT to write, debug, and understand SQL queries
- [[Core Tableau Concepts]] — How Tableau connects to databases and uses SQL under the hood
