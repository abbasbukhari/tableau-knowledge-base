---
tags: [tableau, concepts, dates, reference]
type: reference
topic: Dates
---

# Discrete vs Continuous Dates

📍 **Course Sections:** 6 (Filtering Dates, Measures & Strings) · 14 (Date-Based Analysis)

> [!info] 📎 Official Reference
> [Dates in Tableau — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/dates.htm)

> [!example] 📸 Screenshots
> ![[dates-drag-options.png]]
> *Right-click date drag showing discrete (blue) vs continuous (green) options*
> ![[dates-pills-comparison.png]]
> *Blue pill (discrete) vs green pill (continuous) on the Columns shelf*
> ![[dates-hierarchy-expand.png]]
> *Date hierarchy drilling down Year > Quarter > Month in a chart*

> One of the most confusing things in Tableau — but once it clicks, it transforms how you work with time.

> [!note] From the Course
> Section 14 revisits this concept at the intermediate level because the instructor knows it doesn't fully click the first time. The key insight he uses: **discrete dates create headers (buckets), continuous dates create an axis (a number line)**. The practical test: if you want to compare "January across all years," use discrete (you get a header for Jan). If you want a timeline from 2020 to 2024, use continuous (you get a flowing axis). The course also shows that you can represent a continuous date as discrete and vice versa — right-clicking the pill gives both options. This comes up again in Prep (date truncation before pivoting) and in LODs (using DATEPART vs DATETRUNC).

---

## The Core Difference

| | Discrete Date | Continuous Date |
|---|---|---|
| **Pill colour** | Blue | Green |
| **Visual output** | **Headers** — separate columns or row labels | **Axis** — a continuous timeline |
| **Chart type** | Bar chart (each period = a bar) | Line chart (smooth timeline) |
| **Examples** | "Q1", "January", "2023" | Jan 1 → Dec 31 range |

> [!note] From the Course
> A date has three parts: year, month, day. You choose which part(s) to visualize:
> - **Discrete (date part):** Shows just one component (e.g., all Januaries stacked, ignoring year)
> - **Continuous (date value):** Combines components (e.g., Jan 2021, Feb 2021... Jan 2022...) on a timeline

---

## How to Switch

Right-click a date field pill → choose **Discrete** or **Continuous**

Or: Right-click drag a date field onto Rows/Columns → Tableau shows a menu letting you choose.

> [!tip] The Right-Click Drag Trick
> This is the clearest way to see all options. When you right-click drag, Tableau shows you:
> - **Top section:** Discrete options (Year, Month, Day, etc.)
> - **Bottom section:** Continuous options (with same granularity but on an axis)

---

## Date Hierarchy (Discrete)

When you drag a date field, Tableau creates a **hierarchy** you can drill into:

```
Year → Quarter → Month → Week → Day
```

Click the **+** on the pill to drill down. Click the date field name to collapse.

---

## Date Part vs Date Value (Continuous)

When dragging a date to the view, Tableau offers two options for each level:

| Option | Meaning | Result |
|---|---|---|
| **YEAR(Date)** (top half) | Discrete — each year is a separate header | "2021", "2022", "2023" as columns |
| **YEAR(Date)** (bottom half) | Continuous — year treated as a number on an axis | Smooth timeline |

> [!tip] Right-click drag
> Right-click drag a date field onto the shelf to see all options clearly before choosing.

---

## Common Date Scenarios

**Monthly bar chart (each month is a bar):**
→ Discrete: MONTH(Date) on Columns, any measure on Rows

**Year-over-year line chart (all years on one timeline):**
→ MONTH(Date) continuous on Columns, colour by YEAR(Date) discrete

**Full date timeline:**
→ Continuous DAY(Date) on Columns → gives a smooth daily axis

---

## Fiscal Year

To set a fiscal year start: **Data menu → Edit Dates → Fiscal Year Start**

---

## 🔗 Related Notes

- [[Date Functions]]
- [[Core Tableau Concepts]]
- [[Table Calculations]]
