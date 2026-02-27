---
tags: [tableau, prep, reference]
type: reference
topic: Tableau Prep
---

# Tableau Prep Guide

📍 **Course Sections:** 33 (Intro) · 34 (Loading Data) · 35 (Calculations) · 36 (Aggregates) · 37 (Pivot) · 38 (Unions) · 39 (Joins) · 40 (Project 1) · 41 (Project 2)

> [!info] 📎 Official Reference
> [Get Started with Tableau Prep — Tableau Help](https://help.tableau.com/current/prep/en-us/prep_get_started.htm)

> [!note] 🎬 What Jed Shows — Sections 33–35 (Tableau Prep)
> **Flow Canvas (Section 33 intro):** Jed opens Prep Builder and the flow canvas fills the top half — step boxes connected by arrows: Input (blue) → Clean (green) → Output (green). The Profile pane fills the bottom half showing each field as a horizontal bar chart of value distribution. He compares this to doing the same clean in Excel: Excel = do it again manually next month; Prep = run the same flow in seconds, every time.
>
> **Profile Pane (Section 34 intro):** Jed clicks a field in the profile view — all unique values appear as horizontal bars sized by frequency. Clicking a bar value highlights just those rows in the data grid on the right. He right-clicks a value → **Keep Only** and it adds a filter step automatically to the Changes log on the right — every transformation is tracked.
>
> **Clean Step Calculation (Section 35):** Jed clicks the **+** button in the field list → **Create Calculated Field** — the same Tableau formula editor opens in the right panel. He builds a formula (e.g. SPLIT or DATEPARSE) and the profile pane updates instantly to preview the output. No need to run a query — you see results as you type.

> Tableau Prep Builder is a visual data preparation tool — think of it as a pipeline builder that cleans, reshapes, and combines your data before it reaches Tableau Desktop.

> [!note] From the Course
> The instructor's core argument for Prep over manual Excel cleaning: **repeatability and automation**. If you clean data manually in Excel today, you have to do it again next month. A Prep flow runs in seconds, every time, without errors. Section 33 opens with the comparison: "Prep vs the manual way of doing things" — Excel methods like filtering, copy-pasting, and manual transformations are fragile and time-consuming. Prep is code-free but powerful. The course runs through 9 full sections with hands-on exercises including two end-to-end real-world projects (superstore analysis and aircraft maintenance). Key Prep mindset: **build your flow once, run it forever**.

---

## Why Prep Instead of Desktop?

| Task | Desktop | Prep |
|---|---|---|
| Quick formula | ✅ | ✅ |
| Complex reshaping | ⚠️ Limited | ✅ |
| Reusable, automated flow | ❌ | ✅ |
| Visual step-by-step pipeline | ❌ | ✅ |
| Output to multiple destinations | ❌ | ✅ |
| Scheduling (with Data Management) | ❌ | ✅ |

---

## Interface Overview

| Area | What It Does |
|---|---|
| **Flow pane** (top) | Visual pipeline — add steps by dragging connections |
| **Profile pane** (bottom-left) | Distribution of each field's values; switch between "Detail" (discrete values) and "Summary" (ranges) view |
| **Data grid** (bottom-right) | Row-level preview of the data |
| **Changes pane** | Log of every transformation you've made; click pencil to edit a step, click X to delete/undo a single step |

> [!note] From the Course
> The Changes pane is incredibly powerful for iteration. You can click on any step in the changelog to see the state of your data at that point, without having to undo everything after it. This allows you to make surgical changes to your flow mid-stream.

---

## Step Types

| Step | What It Does |
|---|---|
| **Input** | Loads your data source (CSV, Excel, database, etc.) |
| **Clean** | Profile, filter, rename, split, calculate fields |
| **Aggregate** | Group and aggregate data (like a SQL GROUP BY) |
| **Pivot** | Reshape wide ↔ tall |
| **Join** | Combine two branches of the flow on a key |
| **Union** | Stack two branches with the same structure |
| **Output** | Write to file (.hyper, CSV, published data source) |
| **Script** | Run R or Python script on the data |

---

## Clean Step — Key Operations

### Renaming & Organising Fields
- Double-click a field name to rename
- Click the X on a field to remove it
- Drag fields to reorder

### Filtering Rows
Click a value in the profile view → **Keep Only** or **Exclude**
Or: Add a filter using a formula.

**Date filtering options:**
- Selected Values, Range of Dates, Relative Dates (last 30 days, etc.)

### Splitting Fields
Click the field options (⋮) → **Split Values** → Automatic or Custom.

### Grouping (Fuzzy Matching)
Click the field options → **Group Values** → Spelling, Pronunciation, or Manual.
Great for standardising "New York", "new york", "NY" → all become one value.

### Calculated Fields
Click the **+** in the field list → **Create Calculated Field**.
Same Tableau function syntax as Desktop.

### Handling NULLs
- Filter out: Filter → Is Null / Is Not Null
- Replace: Calculated field with `IFNULL([Field], "Unknown")`

---

## Aggregate Step

Reduces detail level — like GROUP BY in SQL.

1. Add an Aggregate step
2. Drag fields you want to **Group By** into the left panel
3. Drag measures you want to **aggregate** into the right panel
4. Choose aggregation: SUM, AVG, COUNT, COUNTD, MIN, MAX, MEDIAN

> [!tip] Use Aggregate to create lookup tables
> Aggregate to the right grain → join the result back to the main flow.

---

## Pivot Step

### Wide to Tall (Unpivot)
1. Add a Pivot step
2. In the left panel, drag the columns you want to pivot into "Pivoted Fields"
3. Rename the Name and Value fields

### Tall to Wide (Pivot)
Rows to Columns — less common, but possible in Prep.

---

## Join Step

1. Two input branches → connect both to a Join step
2. Define the join clause (matching fields)
3. Choose join type: Inner, Left, Right, Full Outer
4. Review the Join Clauses and recommended join type at the bottom

**Quality Gate:** After joining, check that the row count is what you expect. Add a COUNT of the key fields to verify.

---

## Union Step

Stacks rows from two branches.

- Matching fields are merged automatically
- Mismatched fields appear side by side — use **Merge Fields** to combine them
- A `Table Names` field is added showing which branch each row came from

**Wildcard Union:** In the Input step → connect to a folder → all matching files are unioned.

---

## Output Step

Destinations:
- **File (.hyper)** — a Tableau extract for Desktop
- **CSV** — plain text
- **Published Data Source** — pushes to Tableau Server/Cloud
- **Database** — write back to a table

---

## Publishing & Scheduling Flows

1. **File menu → Publish Flow** → choose a Tableau Server/Cloud project
2. On Tableau Cloud: set a schedule under the flow settings
3. Requires **Data Management Add-On** for automated scheduling

---

## Prep vs Desktop Functions

Both share the same function syntax but Prep has some extras:

| Function | Notes |
|---|---|
| `MAKEDATE(y,m,d)` | Both |
| `DATEDIFF` | Both |
| `CONTAINS`, `STARTSWITH` | Both |
| `REGEX_EXTRACT` | **Prep only** |
| `REGEX_REPLACE` | **Prep only** |
| `RUNNING_SUM` | Desktop table calc — not in Prep |
| `FIXED` LOD | **Desktop only** — Prep uses Aggregates instead |

---

## ⚠️ Common Mistakes

- Pivoting when you should join (or vice versa)
- Not checking row counts after each step
- Building everything in one long chain — use branches and rejoin for complex flows
- Forgetting to update the Input step when the source file path changes

---

## 🔗 Related Notes

- [[Pivot vs Table Structure]]
- [[Joins, Unions & Relationships]]
- [[Data Cleansing]]
- [[String Functions]]
