---
tags: [tableau, data-prep, pivot, reference]
type: reference
topic: Data Structure
---

# Pivot vs Table Structure

📍 **Course Sections:** 9 (Data Cleansing) · 11 (Structure & Pivots) · 37 (Prep: Pivot)

> [!info] 📎 Official Reference
> [Pivot Data — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/pivot.htm)

> [!example] 📸 Screenshots
> ![[pivot-wide-vs-tall.png]]
> *Wide (unpivoted) table vs tall (pivoted) table — side by side*
> ![[pivot-dialog.png]]
> *Pivot dialog on the data source page — selecting columns to pivot*
> ![[pivot-aggregate-pitfall.png]]
> *Before/after aggregate comparison showing the pivot pitfall*

> Getting the data shape right is one of the most important (and most overlooked) steps in Tableau.

> [!note] From the Course
> Sections 9 and 11 hammer this concept repeatedly because it's where beginners get stuck most often. The instructor's test: "Can you drag this field into Color or onto a shelf and get something meaningful?" If your months are column headers (Jan, Feb, Mar…), the answer is no — they need to be rows. The pivot chapter (Section 37 in Prep) also covers the **WARNING on numerical duplicates**: when you pivot data that has duplicated keys across columns, you can accidentally create double-counted records. Always validate your row count before and after pivoting. Real-world analogy: a wide table is like a spreadsheet report — great for printing, terrible for analysis. A tall table is like a database — flexible and Tableau-ready.

---

## The Core Difference

### Wide / Pivot Table (Bad for Tableau)
Each category gets its own column:

| Product | Jan | Feb | Mar | Apr |
|---|---|---|---|---|
| Widget A | 100 | 120 | 90 | 110 |
| Widget B | 200 | 180 | 220 | 195 |

**Problem:** Tableau can't aggregate across Jan, Feb, Mar, Apr automatically. Each month is a separate field, so you'd need separate pills for each month.

---

### Tall / Table Structure (Good for Tableau)
One row per observation:

| Product | Month | Sales |
|---|---|---|
| Widget A | Jan | 100 |
| Widget A | Feb | 120 |
| Widget B | Jan | 200 |

**Why Tableau loves this:** You can drag `Month` to a dimension shelf and `Sales` to a measure shelf — Tableau aggregates automatically.

---

## How to Convert: Wide → Tall (Unpivot)

In the **Data Source pane**:
1. Select all the columns you want to unpivot (e.g., Jan, Feb, Mar, Apr)
2. Right-click → **Pivot**
3. Tableau creates two new columns: `Pivot Field Names` (the column headers) and `Pivot Field Values` (the values)
4. Rename these (e.g., "Month" and "Sales")

---

## How to Convert: Tall → Wide (Pivot)

This is less common but sometimes needed:
- Use **Tableau Prep** for complex reshaping
- In Desktop: use a crosstab workaround with dimensions on Columns

---

## Pivot Gotchas

> [!warning] Pivoting can inflate aggregates
> If your wide table has both a Sales column AND the same data appears elsewhere in the structure, pivoting can double-count. Always validate totals after pivoting.

**Two connections strategy:**
Keep both the original (wide) and the pivoted (tall) connection in your workbook. Use whichever structure suits the specific sheet.

---

## Tableau Prep vs Desktop for Pivots

| Tool | Pivot Capability |
|---|---|
| **Tableau Desktop** | Basic pivot in Data Source pane — quick, limited |
| **Tableau Prep** | Full pivot/unpivot with preview, calculated pivot fields, multi-level pivots |

For complex reshaping, use Tableau Prep and publish the output.

---

## Real-World Example

**Scenario:** Sales data has columns for each year (2020, 2021, 2022, 2023).
**Goal:** Line chart showing all years as a continuous trend.

**Problem with wide format:** You'd need a separate line for each year column — messy.
**After pivot:** Year becomes a dimension, Sales becomes one measure → one line per year, automatic.

---

## 🔗 Related Notes

- [[Data Cleansing]]
- [[Joins, Unions & Relationships]]
- [[Tableau Prep Guide]]
