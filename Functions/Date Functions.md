---
tags: [tableau, functions, dates, reference]
type: reference
topic: Date Functions
---

# Date Functions

📍 **Course Sections:** 14 (Date-Based Analysis) · 35 (Prep: Calculations)

> [!info] 📎 Official Reference
> [Date Functions — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/functions_functions_date.htm)

> [!example] 📸 Screenshots
> ![[date-datediff-example.png]]
> *DATEDIFF() calculating days/months between two dates*
> ![[date-datepart-output.png]]
> *DATEPART() extracting year or month from a date field*
> ![[date-dateadd-example.png]]
> *DATEADD() shifting a date forward or backward*

> **Use when:** You need to extract parts of dates, calculate differences, add/subtract time, or build custom date fields.

> [!note] From the Course
> Section 14 is entirely dedicated to date-based analysis and builds on the discrete vs continuous dates concept. The instructor shows three main extraction functions — DATEPART (returns a number), DATENAME (returns a string label), DATETRUNC (truncates to a level, keeping the date type). Key real-world example: pulling Milestone dates and wanting just the month number to sort or filter. Also covers **fiscal year** setup: many companies don't run Jan–Dec, so Tableau lets you define when your fiscal year starts (Data Source → Date Properties → Fiscal Year Start). DATEDIFF is the most used function in business analytics — "how many days between order and ship date?" TODAY() and NOW() enable live age calculations that update automatically every time the dashboard refreshes.

---

## Quick Reference Table

| Function | Syntax | What It Does |
|---|---|---|
| `DATEPART` | `DATEPART('part', date)` | Returns numeric part of date |
| `DATENAME` | `DATENAME('part', date)` | Returns named part as string |
| `DATETRUNC` | `DATETRUNC('part', date)` | Truncates date to specified granularity |
| `DATEADD` | `DATEADD('part', n, date)` | Adds n units to a date |
| `DATEDIFF` | `DATEDIFF('part', start, end)` | Difference between two dates |
| `MAKEDATE` | `MAKEDATE(year, month, day)` | Builds a date from integer parts |
| `MAKETIME` | `MAKETIME(hour, min, sec)` | Builds a time value |
| `MAKEDATETIME` | `MAKEDATETIME(date, time)` | Combines date and time |
| `TODAY` | `TODAY()` | Current date (no time) |
| `NOW` | `NOW()` | Current date and time |
| `DAY` | `DAY(date)` | Day number (1–31) |
| `MONTH` | `MONTH(date)` | Month number (1–12) |
| `YEAR` | `YEAR(date)` | 4-digit year |

---

## Date Part Strings

Use these string literals inside date functions:

| Part String | Meaning |
|---|---|
| `'year'` | Year |
| `'quarter'` | Quarter (1–4) |
| `'month'` | Month (1–12) |
| `'week'` | Week of year |
| `'day'` | Day of month |
| `'hour'` | Hour |
| `'minute'` | Minute |
| `'second'` | Second |
| `'weekday'` | Day of week (1=Sunday by default) |

---

## Detailed Notes

### DATEPART — Extract a numeric part
```tableau
DATEPART('year', [Order Date])     // → 2023
DATEPART('month', [Order Date])    // → 11 (November)
DATEPART('weekday', [Order Date])  // → 2 (Monday, if Sunday=1)
DATEPART('quarter', [Order Date])  // → 4 (Q4)
DATEPART('day', [Order Date])      // → 15
```

> [!note] From the Course
> DATEPART is what Tableau uses under the hood when you drag a date field and select discrete (not continuous). For example, dragging Order Date and selecting "Month discrete" is equivalent to creating a calculated field with `DATEPART('month', [Order Date])`.
> - It returns a NUMBER, not a string
> - Always use quotation marks around the date part string: `'year'`, not year
> - For continuous vs discrete: DATEPART creates a discrete representation; you can also convert a continuous date to discrete by right-clicking and "Convert to Discrete"

### DATENAME — Extract a named part (as string)
```tableau
DATENAME('month', [Order Date])    // → "November"
DATENAME('weekday', [Order Date])  // → "Monday"
```
> Use `DATENAME` when you want labels like "Q1", "Monday" rather than numbers.

### DATEDIFF — Days/months/years between two dates
```tableau
DATEDIFF('day', [Order Date], [Ship Date])    // days to ship
DATEDIFF('month', [Start Date], TODAY())      // months since start
DATEDIFF('year', [Birth Date], TODAY())       // age in years
DATEDIFF('day', [Date A], [Date B])           // positive if Date B is later
```

> [!warning] Order matters: DATEDIFF('day', start, end). Positive = end is later.

> [!note] From the Course
> **DATEDIFF counts whole units only** — `DATEDIFF('year', Jan 1, Dec 31)` returns 0 (not even 1 year has passed). This is important for accuracy. The course recommended:
> - For precision, use smaller units and divide: `DATEDIFF('month', start, end) / 12` gives you decimal years
> - **Rounding behavior**: It appears to round based on whether the decimal is 5 or greater. Test with sample data to confirm behavior for your use case
> - **Quality tip**: Always test DATEDIFF on your actual data to understand how it rounds at the boundaries
> - The course showed examples where 11.83 months approximates two years (actually 1.83 years)

### DATEADD — Add/subtract time
```tableau
DATEADD('day', 7, [Order Date])       // 7 days later
DATEADD('month', -3, TODAY())         // 3 months ago
DATEADD('year', 1, [Contract Date])   // 1 year later
DATEADD('day', [Days Field], [Date])  // Add a dynamic field value
```

> [!note] From the Course
> DATEADD can use either constant values or fields:
> - With constants: `DATEADD('day', 5, [Date])` always adds 5 days
> - With fields: `DATEADD('day', [Custom Days], [Date])` adds the value from another column
>
> The course demonstrated adding different date parts, and noted that DATEADD may output as datetime (with time component) even if your input is pure date. If you want just the date portion, convert the data type to "date" (without time).
> - Useful for creating offset comparisons (e.g., same date last year)
> - Can chain: `DATEADD('month', -1, DATEADD('day', -1, [Date]))` for "last day of previous month"

### DATETRUNC — Snap to the start of a period
```tableau
DATETRUNC('month', [Order Date])    // → first day of that month
DATETRUNC('year', [Order Date])     // → Jan 1 of that year
DATETRUNC('week', [Order Date])     // → start of that week
```
> Use `DATETRUNC` to group dates into periods for comparison.

### MAKEDATE — Build a date from parts
```tableau
MAKEDATE(2024, 12, 31)                         // → 31/12/2024
MAKEDATE(YEAR([Date]), MONTH([Date]), 1)       // → first day of same month
```
> Useful when your data has year, month, day as separate integer columns.

### TODAY / NOW
```tableau
TODAY()                             // 2026-02-23
NOW()                               // 2026-02-23 14:32:00
DATEDIFF('day', [Order Date], TODAY())   // days since order
```

---

## Common Patterns

**Age calculation:**
```tableau
DATEDIFF('year', [Birth Date], TODAY())
```

**Days overdue:**
```tableau
IF [Due Date] < TODAY() THEN DATEDIFF('day', [Due Date], TODAY()) ELSE 0 END
```

**First day of current month:**
```tableau
DATETRUNC('month', TODAY())
```

**Same period last year:**
```tableau
DATEADD('year', -1, [Order Date])
```

---

## ⚠️ Common Mistakes

- `DATEDIFF` counts **whole units** only — `DATEDIFF('year', Jan 1, Dec 31)` = 0
- `TODAY()` returns a **date**, `NOW()` returns a **datetime** — mixing them can cause issues
- `MAKEDATE` needs **integers** — wrap with `INT()` if inputs are floats
- Don't confuse `DATEPART` (number) with `DATENAME` (string)

---

## 🔗 Related Notes

- [[Logic & IF Functions]]
- [[Table Calculations]]
- [[Core Tableau Concepts]]
