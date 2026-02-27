---
tags: [tableau, functions, logic, reference]
type: reference
topic: Logic & IF Functions
---

# Logic & IF Functions

📍 **Course Sections:** 13 (Logic Analysis — IF Functions & Variations)

> [!info] 📎 Official Reference
> [Logical Functions — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/functions_functions_logical.htm)

> [!example] 📸 Screenshots
> ![[logic-if-elseif-syntax.png]]
> *IF / ELSEIF / ELSE statement in the calculation editor*
> ![[logic-case-syntax.png]]
> *CASE function syntax with multiple conditions*
> ![[logic-conditional-colour.png]]
> *Conditional colour coding on a chart using IF logic*

> **Use when:** You need conditional logic — categorising data, handling NULLs, or computing values based on rules.

---

> [!note] From the Course
> IF functions appear in **every** analytical tool: SQL, Tableau, Power BI, Excel, Python. Learning them once means you're equipped everywhere. The instructor's analogy: if you're hungry → eat McDonald's; if you're thirsty → drink water. The condition is whether you're hungry or thirsty — the outcome is the action you take. Data analysis works exactly the same way.
>
> **Key concepts:** (1) A **condition** or criteria (2) Whether that condition is true or false (3) An **outcome or action** that results. This three-part structure never changes, no matter how complex the formula gets.

---

## Quick Reference Table

| Function | Syntax | Use When |
|---|---|---|
| `IF` | `IF cond THEN val [ELSEIF] [ELSE] END` | Multiple conditions with different outcomes |
| `IIF` | `IIF(cond, true_val, false_val)` | Simple true/false, single line |
| `CASE` | `CASE expr WHEN v THEN r ... ELSE END` | Matching one field against discrete values |
| `ZN` | `ZN(expr)` | Replace NULL with 0 |
| `IFNULL` | `IFNULL(expr, replacement)` | Replace NULL with any value |
| `ISNULL` | `ISNULL(expr)` | Returns TRUE if value is NULL |
| `AND` | `cond1 AND cond2` | Both conditions must be true |
| `OR` | `cond1 OR cond2` | Either condition must be true |
| `NOT` | `NOT condition` | Negates a condition |

---

## IF Statement

```tableau
IF [Profit] > 0 THEN "Profitable"
ELSEIF [Profit] = 0 THEN "Break Even"
ELSE "Loss"
END
```
- Use `ELSEIF` (not `ELSE IF`) for additional conditions
- `ELSE` is optional but recommended as a catch-all
- Can return strings, numbers, dates, or Booleans

**Nested IF (use CASE instead when possible):**
```tableau
IF [Region] = "East"  THEN "Zone A"
ELSEIF [Region] = "West"  THEN "Zone B"
ELSEIF [Region] = "North" THEN "Zone C"
ELSE "Other"
END
```

---

## IIF — Inline IF (one-liner)

```tableau
IIF([Profit] > 0, "Profit", "Loss")
IIF(ISNULL([Phone]), "No Phone", [Phone])
```
> IIF handles NULL as a third option (returns NULL result if condition is NULL).

---

## CASE Statement

```tableau
CASE [Category]
  WHEN "Furniture"        THEN "Group A"
  WHEN "Office Supplies"  THEN "Group B"
  WHEN "Technology"       THEN "Group C"
  ELSE "Unknown"
END
```
> [!tip] CASE vs IF
> Use **CASE** when comparing one field against fixed values (cleaner).
> Use **IF** when your conditions involve comparisons (`>`, `<`, `AND`, `OR`).

---

## NULL Handling

### ZN — Zero if Null
```tableau
ZN([Sales])                  // NULL → 0
ZN([Sales]) * [Quantity]     // safe multiplication
```

### IFNULL — Replace NULL with any value
```tableau
IFNULL([Phone], "N/A")
IFNULL([Manager Name], "No Manager")
IFNULL([Sales], 0)           // same as ZN for numbers
```

### ISNULL — Check for NULL
```tableau
ISNULL([Email])              // TRUE if NULL
IF ISNULL([Ship Date]) THEN "Not Shipped" ELSE "Shipped" END
```

---

## Boolean Operators

```tableau
[Sales] > 1000 AND [Region] = "East"
[Category] = "Tech" OR [Category] = "Software"
NOT [Returned]
NOT ISNULL([Customer ID])
```

> [!warning] NULL in boolean logic
> `NULL AND TRUE` = NULL (not FALSE). Use `ISNULL()` to check explicitly.

---

## Row-Level vs Aggregate Logic

| Type | Example | When it runs |
|---|---|---|
| Row-level | `IF [Profit] > 0 THEN 1 ELSE 0 END` | On each row before aggregation |
| Aggregate | `IF SUM([Profit]) > 0 THEN "Good" END` | After aggregation |

> [!warning] Don't mix row-level and aggregate in the same IF
> `IF [Sales] > AVG([Sales]) THEN ...` — this will error. Compute separately.

---

## Common Patterns

**Binary flag (0/1) for filtering or counting:**
```tableau
IF [Profit] > 0 THEN 1 ELSE 0 END
```

**Count records meeting a condition:**
```tableau
SUM(IF [Status] = "Returned" THEN 1 ELSE 0 END)
```

**Categorise a numeric field:**
```tableau
IF [Sales] >= 10000 THEN "High"
ELSEIF [Sales] >= 5000 THEN "Medium"
ELSE "Low"
END
```

---

## ⚠️ Common Mistakes

- Forgetting `END` at the end of `IF` and `CASE` statements
- Using `ELSE IF` (two words) instead of `ELSEIF` — Tableau won't accept it
- Comparing strings with `=` when case differs: `"Apple" ≠ "apple"` — use `LOWER()`
- `ZN` only converts NULL to 0 — for other replacements use `IFNULL`

---

## 🔗 Related Notes

- [[LOD Expressions]]
- [[String Functions]]
- [[Date Functions]]
