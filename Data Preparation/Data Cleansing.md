---
tags: [tableau, data-prep, cleansing, reference]
type: reference
topic: Data Cleansing
---

# Data Cleansing in Tableau

📍 **Course Sections:** 4 (Data Control & Preparation) · 9 (Data Cleansing & File Storage)

> [!info] 📎 Official Reference
> [Prepare Data — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/datasource_prepare.htm)

> [!example] 📸 Screenshots
> ![[cleansing-split-field.png]]
> *Automatic field split on the data source page*
>
> ![[cleansing-rename-retype.png]]
> *Renaming a field and changing its data type in the data source*
> ![[cleansing-live-vs-extract.png]]
> *Live vs Extract connection toggle on the data source page*

> Dirty data = wrong insights. Here's a systematic approach to identifying and fixing data quality issues in Tableau Desktop.

> [!note] From the Course
> Section 9 defines data cleansing as the process of detecting and correcting (or removing) inaccurate records from a dataset. The instructor's real-world framing: you'll almost never receive clean data. Common issues encountered in the course exercises: gaps in data (missing time periods), missing field values (NULLs), wrong data types (numbers stored as strings), inconsistent formatting (mixed case, extra spaces, inconsistent delimiters), and pivot/wide-format data that needs to be restructured. The course also covers **data exploration** as the first step — before cleaning, understand the shape of the data. Pull everything in, do a rough count of rows/nulls/distinct values, *then* clean.

---

## Data Cleansing Checklist

Before building any analysis, run through these checks:

- [ ] **Row count** matches expected source (no missing rows, no duplicates)
- [ ] **Date fields** are recognised as dates (not strings)
- [ ] **Numeric fields** are recognised as numbers (not strings)
- [ ] **NULL values** are identified and handled
- [ ] **Whitespace** in text fields is trimmed
- [ ] **Inconsistent values** are standardised (e.g., "USA" vs "United States")
- [ ] **Duplicates** are checked and removed if needed
- [ ] **Totals** validated against source data

---

## Data Inspection in Tableau

### Visual Inspection in the Data Source Pane
- Scroll through sample rows to spot issues
- Check column headers — are names clear and correct?
- Check data type icons (calendar = date, # = number, Abc = string, T/F = boolean)

### Data Types to Check
| Icon | Type | Issue to watch for |
|---|---|---|
| `Abc` | String | Numbers stored as text — won't aggregate properly |
| `#` | Number | Dates stored as numbers |
| 📅 | Date | Check format if dates look wrong |
| `T/F` | Boolean | May appear as 0/1 — check meaning |

### Comparing Totals
Build a quick crosstab in Tableau and compare the total against your source system. If they match → data loaded correctly. If not → investigate joins, filters, or data types.

---

## Common Issues & Fixes

### Numbers Stored as Strings
**Problem:** SUM([Revenue]) shows 0 or error
**Fix:** Right-click field → **Change Data Type → Number**
Or: `INT([Revenue])` or `FLOAT([Revenue])` in a calculated field

### Text with Extra Spaces
**Problem:** "East" ≠ "East " (hidden trailing space breaks joins/filters)
**Fix:** `TRIM([Region])` — removes leading and trailing spaces

### Inconsistent Capitalisation
**Problem:** "new york" vs "New York" vs "NEW YORK"
**Fix:** `LOWER([City])` for comparisons, or `PROPER([City])` to standardise display

### Inconsistent Values (Same Thing, Different Names)
**Problem:** "USA", "United States", "US" all mean the same
**Fix 1:** Right-click field → **Group** → merge the variants
**Fix 2:** `REPLACE` or `CASE` statement to standardise
**Fix 3:** Edit **Aliases** (right-click → Aliases)

### NULL Values
**Problem:** NULLs in a measure break arithmetic
**Fix for numbers:** `ZN([Field])` or `IFNULL([Field], 0)`
**Fix for strings:** `IFNULL([Field], "Unknown")`
**Identify NULLs:** `ISNULL([Field])` returns TRUE if NULL

### Duplicate Rows
**Problem:** Row count higher than expected; metrics inflated
**Causes:** Bad join (many-to-many), union with duplicates, source data issue
**Check:** `COUNTD([Unique ID])` vs `COUNT([Unique ID])` — if different, duplicates exist

### Pivot Structure (Wide Table)
**Problem:** Each month is a column — Tableau can't aggregate across columns
**Fix:** Select the date columns in Data Source pane → right-click → **Pivot**
See [[Pivot vs Table Structure]]

---

## Data Splitting

Right-click a field in the Data Source pane → **Split** (automatic) or **Custom Split**.

- **Automatic split:** Tableau detects the delimiter and splits into multiple columns
- **Custom split:** You specify the delimiter and how many tokens to extract

Each split creates a calculated field using the `SPLIT()` function behind the scenes.

---

## Managing Multiple Data Sources

**Replace Data Source:**
If the structure is identical but the file changed (e.g., new monthly file):
**Data menu → Replace Data Source** → point to new file → all references update automatically.

**Replace References:**
If field names changed: **Data menu → Edit Data Source Aliases** or re-map individual field references.

---

## ⚠️ Watch Out For

- Fixing data in Tableau is a workaround — always fix at the source if possible
- Calculated field fixes apply only in Tableau, not to the underlying data
- Splitting creates more fields to manage — document what each new field represents

---

## 🔗 Related Notes

- [[Pivot vs Table Structure]]
- [[String Functions]]
- [[Joins, Unions & Relationships]]
