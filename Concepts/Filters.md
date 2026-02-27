---
tags: [tableau, concepts, filters, reference]
type: reference
topic: Filters
---

# Filters in Tableau

📍 **Course Sections:** 6 (Filtering Dates, Measures & Strings) · 16 (Advanced Filtering)

> [!info] 📎 Official Reference
> [Filtering Data — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/filtering.htm)

> [!example] 📸 Screenshots
> ![[filters-dialog-tabs.png]]
> *Filter dialog showing General, Wildcard, Condition, Top tabs*
> ![[filters-context-shelf.png]]
> *Context filter shown separately at the top of the Filters shelf*
> ![[filters-card-on-dashboard.png]]
> *Filter control card displayed on a dashboard*

> **Key insight:** Filters are applied in a specific order. Understanding that order prevents incorrect results.

> [!note] From the Course
> Filtering is covered across three sections: Section 6 (beginner — Keep Only/Exclude, date filters, relative date filters, measure filters, filter controls on dashboards), Section 16 (advanced — Top/Bottom filtering, condition filtering, wildcard filtering, and combining filter types), and again in Sections 22–23 when FIXED LOD and Context filters become critical. The most important concept the instructor repeats: **FIXED LODs compute BEFORE dimension filters** — so if your FIXED result seems wrong, the first thing to check is whether you need to make that dimension filter a Context filter. Wildcard filtering is powerful for user-facing dashboards: "show me all products containing the word 'large'" typed freely into a search box.

---

## Filter Order of Operations

```
1. Extract Filters         ← Applied when extract is created
2. Data Source Filters     ← Applied before data enters Tableau
3. Context Filters         ← Establish a sub-dataset for other filters to work within
4. FIXED LOD Expressions   ← Computed here (after context, before dimensions)
5. Dimension Filters       ← Filter by categorical fields
6. Measure Filters         ← Filter by aggregated values (INCLUDE/EXCLUDE LODs here too)
7. Table Calculation Filters ← Applied last, after view is computed
```

> [!warning] Table calculation filters are computed LAST
> They don't reduce the data — they only hide marks. The underlying values still exist.

---

## Types of Filters

### Dimension Filters
Filter by categorical values (strings, discrete dates, booleans).
- **Keep Only / Exclude** — right-click a mark in the view
- **Drag to Filter shelf** — gives a full dialog with options

**Sub-types in the dialog:**
| Tab | Use For |
|---|---|
| General | Select specific values from a list |
| Wildcard | Match by pattern (contains, starts with…) |
| Condition | Filter by a formula or aggregation |
| Top | Keep top/bottom N by a measure |

---

### Measure Filters
Filter by aggregated numeric values.

> [!tip] Aggregate vs Row Level
> - **Aggregate filter** (most common): filters after SUM/AVG — e.g., "show regions where SUM(Sales) > 10,000"
> - **Row-level filter**: filters individual rows before aggregation — e.g., "exclude rows where Sales is NULL"

---

### Date Filters

**Discrete date filter:**
- Right-click drag date → choose a discrete level (Year, Month, etc.)
- Pick specific values from a list

**Continuous date filter:**
- Gives a date range slider
- Options: Range of dates, Starting date, Ending date, Special (NULL)

**Relative date filter:**
- "Last 30 days", "This month", "Last N weeks"
- Updates dynamically — great for live dashboards

---

### Quick Filters (Show Filter)

Right-click any field in the Data pane or on a shelf → **Show Filter**

Display options:
| Style | Best For |
|---|---|
| Single Value (list) | One selection at a time |
| Multiple Values (list) | Selecting several items |
| Single Value (dropdown) | Saves space |
| Wildcard Match | Letting users type to search |
| Slider | Numeric ranges |

---

## Context Filters

Turn a regular filter into a Context Filter: right-click it on the Filter shelf → **Add to Context**

**Why:** Makes FIXED LODs and other filters compute WITHIN the context, not the whole dataset. Also improves performance on large extracts.

---

## Pre-Filtering (Data Source Filters)

Add filters at the data source level: **Data menu → Edit Data Source Filters**

**When to use:**
- Permanently exclude irrelevant data (e.g., only keep current year)
- Improve performance by reducing data volume
- Security — hide certain rows from all users

---

## Relevant Filters (Cascading)

When showing multiple quick filters, enable **Only Relevant Values** so that selecting a value in one filter restricts the options in others.

Example: Selecting "West" region → the City filter only shows western cities.

---

## Filter on a Field Not in the View

Drag any field to the Filters shelf — you don't have to show it in the visualization.

---

## Applying Filters Across Sheets

Right-click a filter on the shelf → **Apply to Worksheets** → choose:
- This worksheet only
- All worksheets using this data source
- Selected worksheets

---

## ⚠️ Common Mistakes

- Using a table calc filter when you should use a dimension filter (table calc filter doesn't reduce data)
- FIXED LOD not responding to a dimension filter (need Context filter)
- Date filter using wrong level (filtering by Year when you need Month)

---

## 📽️ Key Lectures

| Section | Lecture | Title |
|---|---|---|
| 6 | `6.1` | Getting Started with Filters — Keep Only and Exclude |
| 6 | `6.3` | Filtering Discrete Dates — Right Click Drag Method |
| 6 | `6.4` | Continue with Filters — Continuous Date Filter |
| 6 | `6.5` | Relative Date Filters |
| 6 | `6.6` | Pre-Filtering your Data Source |
| 6 | `6.7` | String Filters |
| 6 | `6.8` | Displaying Filtering Controls — Best Practices |
| 16 | `16.1` | Filtering Top and Bottom, Shelf Calculation, By Field, By Formula |
| 16 | `16.2` | Condition Filtering |
| 16 | `16.3` | Wildcard Filtering, Combination Filtering and the Summary |

---

## 🔗 Related Notes

- [[LOD Expressions]]
- [[Core Tableau Concepts]]
- [[Table Calculations]]
