---
tags: [tableau, concepts, joins, unions, relationships, reference]
type: reference
topic: Data Modeling
---

# Joins, Unions & Relationships

📍 **Course Sections:** 19 (Unions, Joins & Relationships) · 38 (Prep: Unions) · 39 (Prep: Joins)

> [!info] 📎 Official Reference
> [Joins — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/joining_tables.htm) · [Relationships — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/relate_tables.htm)

> [!note] 🎬 What Jed Shows — Section 19 (Unions, Joins & Relationships)
> **Unions (~19.2 intro):** Jed's analogy — Starbucks exports today's orders as one file, tomorrow's as another. You stack them (same columns, more rows). On the Data Source page he drags one table below another and Tableau creates the union automatically. A `Sheet` field appears identifying which file each row came from.
>
> **Joins (~19.6 intro):** Jed opens the Data Source page with two tables and clicks the Venn-diagram icon between them — the join type selector opens. He clicks through Inner, Left, Right, and Full Outer, showing which rows survive each type. He then demonstrates the duplicate row explosion when joining on a non-unique key and says to always validate with `COUNTD([ID])` before and after.
>
> **Relationships (~19.17, ~0:31):** Jed says *"we're going to perform something called a relationship"* — the Data Model canvas shows table boxes connected by a curved "noodle" line instead of the hard join circles. He explains Tableau queries each table separately at the correct grain — no duplicate row explosion, no aggregation errors.

> How to combine multiple data sources in Tableau — and which method to use when.

> [!note] From the Course
> The instructor's analogy for **Unions**: imagine Starbucks extracts today's coffee orders as a file, then tomorrow's as another file, and you want a single dataset to analyse the trend. That's a union — same structure, just more rows stacked on top. **Joins** are different: think of combining a customer table (one row per customer) with an orders table (many rows per customer) — that's a join. **Relationships** are Tableau's smarter default: they handle granularity differences automatically and avoid the duplicate explosion that joins can cause. The course covers 3 union methods, wildcard unions (automatically union all files in a folder), join duplicates, one-to-many, and many-to-many gotchas in depth.

---

## Quick Comparison

| Method | What It Does | Use When |
|---|---|---|
| **Join** | Combines tables **side by side** (adds columns) | You need fields from multiple tables in one view |
| **Union** | Stacks tables **on top of each other** (adds rows) | Same structure, different time periods or files |
| **Relationship** | Flexible smart link between tables | Multiple tables with different granularity (default in newer Tableau) |

---

## Joins

### Join Types

| Type | Returns | Visual |
|---|---|---|
| **Inner Join** | Only rows that match in BOTH tables | ∩ |
| **Left Join** | All rows from left + matches from right (NULLs for non-matches) | ⊃ |
| **Right Join** | All rows from right + matches from left | ⊂ |
| **Full Outer Join** | All rows from both tables (NULLs where no match) | ∪ |

**How to set up:**
1. Open **Data Source** pane
2. Drag a second table next to the first
3. Click the join icon (circles) between them
4. Set the join type and the join keys

### Duplicate Risk
When joining on a non-unique key, you get duplicates:

```
Table A: Order 1 → 3 rows (one per item)
Table B: Order 1 → 1 row (order header)
Inner Join → 3 rows (the header row is repeated for each item)
```
> Always validate join results with `COUNTD([ID])` in both source and joined table.

### Join Without Duplicates
Use a **Relationship** instead of a join when tables have different granularity — Tableau handles the de-duplication automatically.

---

## Unions

Stacks rows from multiple tables. Tables must have matching (or similar) column names.

**How to set up:**
1. In the Data Source pane, drag a table below an existing one
2. Tableau creates a union automatically

**Wildcard Union:** Connect to a folder → Tableau unions all files matching a pattern (e.g., all monthly CSVs).

**Mismatched fields:** If column names differ, Tableau creates a merged field — you can rename or map these manually.

**Automatically added fields:**
- `Sheet` or `Table Name` — tells you which file/sheet each row came from
- `File Paths` — for wildcard unions

---

## Relationships (Tableau's Preferred Method)

A relationship is a **logical connection** between tables. Unlike joins, relationships:
- Don't combine tables at load time
- Are computed at query time based on what the view needs
- Preserve the correct granularity per table
- Avoid double-counting issues from joins

**How to set up:**
1. In the Data Source pane, drag a second table into the canvas
2. Define the relationship field(s) — similar to a join key
3. Tableau shows dashed lines (not solid join circles)

**When relationships are better than joins:**
- Tables have different levels of detail (orders vs customers)
- You need to query each table independently in different views
- You want to avoid duplicate row issues

---

## Many-to-Many Joins

When both tables have repeated values for the join key:
- Produces a **Cartesian product** — every row matched with every matching row
- Row count can explode exponentially
- Use Relationships instead, or pre-aggregate one table before joining

---

## Practical Checklist

Before joining, ask:
- [ ] Are the join keys unique in at least one table?
- [ ] Am I joining on the right granularity?
- [ ] Have I validated row counts before and after?
- [ ] Would a Relationship be safer here?

---

## ⚠️ Common Mistakes

- **Not checking for duplicates** after a join — always validate!
- **Inner join losing data** — if some orders don't have customers, inner join drops them
- **Union with mismatched column names** — fields appear separately; merge them manually
- **Joining when you should use Relationships** — leads to measure inflation

---

## 📽️ Key Lectures — Section 19

| Lecture | Title |
|---|---|
| `19.1` | Union Theory (Mismatched Fields, Missing Fields, etc.) |
| `19.2` | 3 Different Methods for Unions |
| `19.6` | Simple Join Example in Tableau |
| `19.10` | Numerical Validation and Assessing Risk of Join Choice |
| `19.11` | Joining with Duplicates (One-to-One and Many-to-Many) |
| `19.17` | The Solution is Relationships |

---

## 🔗 Related Notes

- [[Core Tableau Concepts]]
- [[Data Cleansing]]
- [[Filters]]
