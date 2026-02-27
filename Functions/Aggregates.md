---
tags: [tableau, functions, aggregates, reference]
type: reference
topic: Aggregate Functions
---

# Aggregate Functions

📍 **Course Sections:** 5 (Grouping, Sorting & Aggregations) · 36 (Prep: Aggregates)

> [!info] 📎 Official Reference
> [Aggregation in Tableau — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/calculations_aggregation.htm)

> [!example] 📸 Screenshots
> ![[aggregates-crosstab-totals.png]]
> *Crosstab showing row totals, column totals, and grand total*
> ![[aggregates-countd-vs-count.png]]
> *COUNT vs COUNTD side by side showing the difference*
> ![[aggregates-heatmap.png]]
> *Heat map with aggregate colour encoding*

> **Use when:** You need to summarise multiple rows of data into a single value.

> [!note] From the Course
> Section 5 introduces grouping and aggregations together because they're closely related — groups are how you define *what* to aggregate, and aggregations determine *how* to summarise. The course shows grouping via the Tableau UI: highlight bars in a chart, click the paperclip icon, and Tableau creates a group on the fly. This is faster than going back to raw data to add a column. Key distinction drilled in the course: **COUNT vs COUNTD** — COUNT includes duplicates, COUNTD counts each unique value once. If a customer appears 5 times in your orders table, COUNT = 5, COUNTD = 1. Always use COUNTD when counting people, products, or IDs.

---

## Quick Reference

| Function | What It Does | Use On |
|---|---|---|
| `SUM` | Total of all values | Numbers |
| `AVG` | Mean average | Numbers |
| `COUNT` | Count of rows (including duplicates) | Any field |
| `COUNTD` | Count of **distinct** values | Any field |
| `MIN` | Smallest value | Numbers, Dates, Strings |
| `MAX` | Largest value | Numbers, Dates, Strings |
| `MEDIAN` | Middle value | Numbers |
| `STDEV` | Sample standard deviation | Numbers |
| `STDEVP` | Population standard deviation | Numbers |
| `VAR` | Sample variance | Numbers |
| `VARP` | Population variance | Numbers |
| `ATTR` | Returns value if all rows are the same, else `*` | Any |

---

## Key Concepts

**Aggregation happens at the granularity of the view.**
Dragging `Sales` to the view → Tableau automatically applies `SUM([Sales])`. You can change this by right-clicking the pill.

**Row-level vs aggregate formulas:**
```tableau
[Profit] / [Sales]              // row-level: divides each row, then sums
SUM([Profit]) / SUM([Sales])   // aggregate: sums first, then divides (usually what you want)
```

**COUNT vs COUNTD:**
```tableau
COUNT([Order ID])    // total rows — if one order has 5 items, counts 5
COUNTD([Order ID])   // unique orders — counts that order once
```

**ATTR:**
```tableau
ATTR([Region])   // shows the region name if all rows in the group share one region
                 // shows * if rows have different regions
```
> Use `ATTR` when you want to display a dimension value as a measure (e.g., in a tooltip).

---

## Changing the Default Aggregation

Right-click a **measure** in the Data pane → **Default Properties → Aggregation** → choose your preferred default.

---

## ⚠️ Common Mistakes

- Using `AVG` when you need a weighted average — `AVG` treats every row equally
- `COUNT([Field])` counts NULLs in some contexts — use `COUNTD` or `COUNT([Field]) WHERE NOT ISNULL`
- Forgetting that `[Field] / [Field]` divides row-by-row, not aggregate-by-aggregate

---

## 🔗 Related Notes

- [[Core Tableau Concepts]]
- [[Table Calculations]]
