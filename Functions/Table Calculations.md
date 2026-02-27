---
tags: [tableau, functions, table-calculations, reference]
type: reference
topic: Table Calculations
---

# Table Calculations

📍 **Course Sections:** 15 (Quick Table Calculations)

> [!info] 📎 Official Reference
> [Table Calculations — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/calculations_tablecalculations.htm)

> [!example] 📸 Screenshots
> ![[tablecalc-running-total.png]]
> *Running total applied to a bar chart*
> ![[tablecalc-direction-settings.png]]
> *Table calculation direction dialog — Table vs Pane vs Cell*
> ![[tablecalc-yoy-comparison.png]]
> *Year-over-year growth calculation output in a view*

> **Use when:** You need calculations that operate *relative to the current view* — running totals, percent of total, rank, period-over-period growth, etc.

> [!note] From the Course
> Table calculations are one of the **biggest value-add tools in Tableau** for very little effort. The instructor's principle: "How quickly can you get the answer the stakeholder needs, with the least complexity?" Quick table calcs answer that question. Running total, YoY growth, % of total that would take hours in Excel take seconds here. This translates directly to better stakeholder experience and better performance reviews — you're delivering value fast, at low cost.

---

## Key Concept: Table Calcs vs Regular Calcs

| | Regular Calculated Field | Table Calculation |
|---|---|---|
| **Computed at** | Row level or aggregate | After aggregation, inside the view |
| **Responds to filters** | Yes | Computed AFTER most filters |
| **Scope** | Whole dataset | Current partition of the view |
| **Edit location** | Calculated field dialog | Right-click measure → Edit Table Calculation |

---

## Quick Reference

| Calculation | What It Does | Common Use |
|---|---|---|
| **Running Total** | Cumulative sum/avg/count | Sales-to-date line |
| **Difference** | Value minus previous value | Month-over-month change |
| **% Difference** | Difference as a % | Growth rate |
| **% of Total** | Each value as % of partition total | Market share, composition |
| **Rank** | Position within partition | Leaderboard, top N |
| **Percentile** | % of values below this point | Distribution analysis |
| **Moving Average** | Average over a window of N values | Smoothed trend line |
| **YTD Total** | Running total resetting each year | Year-to-date performance |
| **YTD Growth** | % change YTD vs same period prior year | Annual tracking |
| **Compound Growth Rate** | Geometric growth rate over time | Business growth |

---

## Direction: Table vs Pane vs Cell

This controls **what** the calculation considers as its "total" or "previous."

| Direction | Scope |
|---|---|
| **Table (across)** | Entire row of the view |
| **Table (down)** | Entire column of the view |
| **Pane (across)** | Within each pane (panel) of the view |
| **Pane (down)** | Down within each pane |
| **Cell** | Each individual cell |

> [!tip] For most time-series calculations (running total, YTD), use **Table (down)** or **Pane (down)**.

---

## Adding a Table Calculation

**Method 1 — Quick Table Calculation:**
1. Right-click a measure pill on Rows/Columns
2. Select **Quick Table Calculation**
3. Choose the type (Running Total, Difference, etc.)

**Method 2 — Edit for more control:**
1. Apply a Quick Table Calculation
2. Right-click again → **Edit Table Calculation**
3. Set Compute Using, Restart Every, etc.

---

## Key Calculations Explained

### Running Total
Cumulative sum from the first value to the current one.
```
Jan: 100  → Running Total: 100
Feb: 150  → Running Total: 250
Mar: 200  → Running Total: 450
```
> Set **Restart Every** to "Year" for year-resetting running totals.

### Difference / % Difference
Change from the previous value.
```
Jan: 100
Feb: 150  → Difference: +50  |  % Difference: +50%
Mar: 120  → Difference: -30  |  % Difference: -20%
```
**Relative To:** Previous, Next, First, Last — controls what you're comparing against.

### % of Total
Each value divided by the total of the partition.
```
East:  400  → 40%
West:  300  → 30%
North: 200  → 20%
South: 100  → 10%
Total: 1000
```

### Rank
Assigns a rank number — 1 = highest by default.
- **Competition (1,2,2,4):** Skips ranks after ties
- **Modified (1,2,2,3):** No skipping after ties
- **Dense (1,2,2,3):** Same as modified
- **Unique (1,2,3,4):** No ties allowed

### YTD Total / YTD Growth
- **YTD Total:** Running total that resets on Jan 1 each year
- **YTD Growth:** Compares this year's YTD to the same point last year

---

## ⚠️ Common Mistakes

- **Wrong direction** — running total going sideways instead of down: check Compute Using
- **Filters removing data needed for calc** — table calcs run after most filters; if filtered data is needed for comparison, the calc will be wrong
- **Mixing table calcs in the same formula as row-level calcs** — this will error
- **% of Total gives 100% per row** — wrong compute direction; should use pane or table level

---

## 📽️ Key Lectures — Section 15

| Lecture | Title |
|---|---|
| `15.1` | Quick Table Variations Demonstration |
| `15.2` | Data Prep + Tables, Panes and Cell |
| `15.4` | Tables, Panes and Cells Direction in a Crosstab |
| `15.7` | Difference |
| `15.8` | Difference Function — Relative To Options |
| `15.9` | Percentage Difference |
| `15.10` | Percent of Total for Pie. Bar Chart Variations |
| `15.11` | Rank Function + Bonus — Bump Chart Explained |
| `15.13` | Compound Growth Rate |
| `15.14` | YTD Total |
| `15.15` | YoY Growth |
| `15.16` | YTD Growth |

---

## 🔗 Related Notes

- [[LOD Expressions]]
- [[Core Tableau Concepts]]
- [[Filters]]
