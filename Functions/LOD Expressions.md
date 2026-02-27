---
tags: [tableau, functions, LOD, reference, expert]
type: reference
topic: LOD Expressions
---

# LOD Expressions (Level of Detail)

📍 **Course Sections:** 22 (Level of Detail — LODs)

> [!info] 📎 Official Reference
> [Level of Detail Expressions — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/calculations_calculatedfields_lod.htm)

> [!note] 🎬 What Jed Shows — Section 22 (LOD Expressions)
> **At 22.3 (~0:26):** Jed says *"one is called Fixed, Exclude, and Include"* and opens the calculation editor showing the FIXED syntax with curly braces — `{ FIXED [Customer ID] : SUM([Sales]) }`. He stresses the curly braces are mandatory and that FIXED ignores dimension filters unless you Add to Context.
>
> **At 22.3 (~6:05):** Jed places the FIXED LOD result and a regular aggregate side by side in the same view. The FIXED value stays constant across all rows while the regular SUM changes per row — this is the "aha moment" for understanding what FIXED actually does differently from a normal aggregate.
>
> **At 22.4 (~0:01):** Jed says *"we're going to use the second LOD function which is Exclude"* and types `{ EXCLUDE [Month] : SUM([Sales]) }` — showing how removing Month from the calculation gives you the annual total even at a monthly view level.

> [!example] 📸 Optional Screenshot
> - `![[lod-fixed-syntax.png]]` ← *FIXED LOD in the calculation editor — curly braces and FIXED keyword clearly visible*

> **Use when:** You need to compute a value at a different level of granularity than what's shown in the view — for example, computing customer totals while the view shows product-level data.

> [!note] From the Course
> LODs are the topic that **"strikes fear into programmers"** — the instructor's words. The secret? Most colleagues don't know them deeply either. If you master LODs, you're considered a **very advanced Tableau user**, and in job interviews, even people who ask LOD questions often don't know them in depth. The course covers **15 real-world case studies** — going slowly, step by step — including: first purchase date per customer, customer classification, proportionality analysis, double FIXED, median LOD, grand totals, and more. Learn by doing problems, not memorising syntax.

---

## The Three Types at a Glance

| Type | Syntax | Behaviour | Ignores dimension filters? |
|---|---|---|---|
| `FIXED` | `{ FIXED [dim] : AGG([measure]) }` | Computes at specified dimensions only | **Yes** (computed before dim filters) |
| `INCLUDE` | `{ INCLUDE [dim] : AGG([measure]) }` | Adds a dimension to the current view level | No |
| `EXCLUDE` | `{ EXCLUDE [dim] : AGG([measure]) }` | Removes a dimension from the current view level | No |

---

## Filter Order of Operations

Understanding where LODs sit in Tableau's filter pipeline is essential:

```
1.  Extract Filters
2.  Data Source Filters
3.  Context Filters          ← FIXED LODs respect these
4.  FIXED LOD computation    ← computed HERE
5.  Dimension Filters        ← FIXED ignores these
6.  INCLUDE / EXCLUDE LODs   ← computed HERE
7.  Measure Filters
8.  Table Calculation Filters
```

> [!warning] FIXED ignores dimension filters
> A FIXED LOD will NOT respond to a regular dimension filter on a sheet.
> To make FIXED respond to a filter, add that field to **Context** (right-click filter → Add to Context).

---

## FIXED LOD

Computes at the dimension(s) you specify, regardless of the view.

```tableau
{ FIXED [Customer ID] : SUM([Sales]) }
```

**What this does:** For every row, returns the total sales for that customer — even if the view is at product level.

**Common uses:**
- Customer lifetime value
- First/last purchase date per customer
- Total sales for a segment to use as a denominator

```tableau
// Total sales per region (ignores product-level view)
{ FIXED [Region] : SUM([Sales]) }

// First order date per customer
{ FIXED [Customer ID] : MIN([Order Date]) }

// Profit ratio vs total company profit
SUM([Profit]) / SUM({ FIXED : SUM([Profit]) })
```

> `{ FIXED : AGG([measure]) }` with **no dimension** = grand total of the entire dataset.

---

## INCLUDE LOD

Adds a dimension to the computation that isn't in the current view.

```tableau
{ INCLUDE [Customer ID] : AVG([Sales]) }
```

**What this does:** At whatever level the view shows, compute average sales *per customer* first, then aggregate that result.

**Use case:** "Average order value per customer" shown at region level — without INCLUDE, you'd get average across all orders, not per customer.

```tableau
// Average sales per customer, shown at region level
AVG({ INCLUDE [Customer ID] : SUM([Sales]) })
```

---

## EXCLUDE LOD

Removes a dimension from the computation — makes the result less granular than the view.

```tableau
{ EXCLUDE [Month] : SUM([Sales]) }
```

**What this does:** At a month-level view, compute the annual total (ignoring month) — useful for showing contribution to a higher-level total.

**Use case:** % of annual total on a monthly chart.

```tableau
SUM([Sales]) / SUM({ EXCLUDE [Month] : SUM([Sales]) })
```

---

## Practical Examples

**% of Total (with FIXED):**
```tableau
SUM([Sales]) / SUM({ FIXED : SUM([Sales]) })
```

**Classify customers by size (computed at customer level, used in any view):**
```tableau
IF { FIXED [Customer ID] : SUM([Sales]) } >= 10000 THEN "High Value"
ELSEIF { FIXED [Customer ID] : SUM([Sales]) } >= 5000 THEN "Mid Value"
ELSE "Low Value"
END
```

**Days since first purchase:**
```tableau
DATEDIFF('day', { FIXED [Customer ID] : MIN([Order Date]) }, TODAY())
```

**Count of customers per segment:**
```tableau
COUNTD({ FIXED [Segment] : COUNTD([Customer ID]) })
```

---

## ⚠️ Common Mistakes

| Mistake | Fix |
|---|---|
| FIXED doesn't respond to a filter | Add that filter field to **Context** |
| Forgetting curly braces `{ }` | Required — LOD syntax is `{ TYPE [dim] : AGG([measure]) }` |
| Using a non-aggregate inside LOD | Must use an aggregate: `SUM`, `MIN`, `MAX`, `AVG`, `COUNTD`, etc. |
| Nesting LODs incorrectly | LODs can reference other fields but not other LODs directly |
| Expecting INCLUDE to ignore filters | INCLUDE responds to ALL filters |

---

## 📽️ Key Lectures — Section 22

| Lecture | Title |
|---|---|
| `22.1` | Welcome to LODs |
| `22.2` | Basic Concept of Level of Detail and Granularity |
| `22.3` | Quick Example of Fixed LOD *(start here)* |
| `22.4` | Exclude LOD |
| `22.5` | Include LOD |
| `22.6` | Case Study 1 — Unique Model Lines per Vendor ID |
| `22.7` | Case Study 2 — Minimum Date + Quality Gates |
| `22.8` | Case Study 3 — Classification with Tolerance |
| `22.9` | Case Study 4 — LOD for the Whole Data Set |
| `22.13` | Case Study 8 — Double Fixed LODs |
| `22.17` | Case Study 12 — Proportionality |
| `22.19` | Case Study 14 — Fixing Grand Totals for Filtering |

---

## 🔗 Related Notes

- [[Table Calculations]]
- [[Filters]]
- [[Logic & IF Functions]]
