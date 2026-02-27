---
tags: [tableau, functions, math, reference]
type: reference
topic: Math Functions
---

# Math Functions

📍 **Course Sections:** 12 (Mathematical Functions) · 35 (Prep: Calculations)

> [!info] 📎 Official Reference
> [Math Functions — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/functions_functions_math.htm)

> [!example] 📸 Screenshots
> ![[math-round-example.png]]
> *ROUND() in a calculated field — syntax and output*
> ![[math-ceiling-floor.png]]
> *CEILING / FLOOR rounding in a table view*
> ![[math-power-sqrt.png]]
> *POWER or SQRT formula in the calculation editor*

> **Use when:** You need to round, truncate, or apply mathematical transformations to numeric fields.

---

## Quick Reference Table

| Function | Syntax | What It Does |
|---|---|---|
| `ROUND` | `ROUND(num, decimals)` | Rounds to `n` decimal places |
| `CEILING` | `CEILING(num)` | Rounds UP to nearest integer |
| `FLOOR` | `FLOOR(num)` | Rounds DOWN to nearest integer |
| `ABS` | `ABS(num)` | Absolute value (removes negative sign) |
| `SIGN` | `SIGN(num)` | Returns -1, 0, or 1 based on sign |
| `POWER` | `POWER(base, exp)` | Base raised to the power of exp |
| `SQRT` | `SQRT(num)` | Square root |
| `EXP` | `EXP(num)` | e raised to the power of num |
| `LOG` | `LOG(num, [base])` | Logarithm (default base 10) |
| `LN` | `LN(num)` | Natural logarithm (base e) |
| `MIN` | `MIN(a, b)` | Returns the smaller of two values |
| `MAX` | `MAX(a, b)` | Returns the larger of two values |
| `ZN` | `ZN(expr)` | Returns 0 if NULL, otherwise returns the value |
| `DIV` | `DIV(int, int)` | Integer division (no remainder) |

---

## Rounding Functions Compared

| Function | Input | Result | Behavior |
|---|---|---|---|
| `ROUND(3.7, 0)` | 3.7 | 4 | Rounds to nearest integer (standard rounding) |
| `ROUND(3.4, 0)` | 3.4 | 3 | 5 or greater rounds up, less than 5 rounds down |
| `CEILING(3.2)` | 3.2 | 4 | Always rounds UP to next integer |
| `CEILING(-3.2)` | -3.2 | -3 | Rounds toward positive (be careful with negatives) |
| `FLOOR(3.9)` | 3.9 | 3 | Always rounds DOWN to previous integer |
| `INT(3.9)` | 3.9 | 3 | Truncates (doesn't round) — same as FLOOR for positive |

> [!warning] CEILING rounds UP even for .1, and sign matters
> `CEILING(3.1)` → 4, not 3. Use `ROUND` if you want standard rounding.
> With negatives: `CEILING(-3.4)` → -3 (going toward positive is "up")

> [!note] From the Course
> The instructor emphasized understanding sign conventions with CEILING/FLOOR. On a number line, "greater value" means toward positive. So:
> - `CEILING(-33.4)` → -33 (not -34, because -33 is greater/more positive)
> - `FLOOR(-28.3)` → -29 (because -29 is less/more negative)
>
> **INT vs ROUND**: INT truncates (removes decimals), ROUND actually rounds. `INT(5.96)` = 5, but `ROUND(5.96, 0)` = 6.

---

## Detailed Notes

### ROUND
```tableau
ROUND([Sales], 2)       // 2 decimal places → 1234.57
ROUND([Sales], 0)       // nearest integer → 1235
ROUND([Sales], -2)      // nearest hundred → 1200
ROUND([Sales], -3)      // nearest thousand → 14000
```

> [!note] From the Course
> ROUND uses standard rounding: 5 and above rounds up, less than 5 rounds down. Examples from the course:
> - 33.176 with decimals hidden shows the full precision: 33.1760...
> - ROUND([Price], 2) on 25.927 → 25.93 (the 7 is ≥5, so it rounds up)
> - Negative decimal places round at larger scales: -2 means nearest hundred, -3 means nearest thousand

### ABS / SIGN
```tableau
ABS([Profit])           // always positive
ABS(-45.5)              // → 45.5
SIGN([Profit])          // -1 if negative, 0 if zero, 1 if positive
SIGN(-100)              // → -1
SIGN(150)               // → 1
```

> Use `SIGN` for colour-coding or conditional logic based on direction.

> [!note] From the Course
> ABS removes the negative sign — it's only interested in magnitude, not sign. SIGN is the opposite — it only cares about the sign convention (positive/negative/zero), returning -1, 0, or 1.
> - **Use ABS in engineering**: The instructor mentioned extensive use in engineering calculations
> - **Use SIGN for**: Identifying direction of change, color-coding profit/loss, direction-based logic
> - **Data type**: Both return numeric outputs suitable for further calculations

### ZN — Zero if Null
```tableau
ZN([Profit])            // returns 0 instead of NULL
ZN([Profit]) + 100      // safe arithmetic even with NULLs
```
> [!tip] Use ZN to prevent NULL from breaking calculations
> `NULL + 5 = NULL`. Wrap with `ZN()` first to get `0 + 5 = 5`.

### POWER / SQRT
```tableau
POWER([Value], 2)       // square
POWER([Value], 0.5)     // same as SQRT
SQRT([Area])
```

---

## ⚠️ Common Mistakes

- `INT()` truncates (doesn't round) — `INT(3.9)` = 3, `INT(5.96)` = 5 (not 6)
- Division by zero causes NULL — use `IIF([Denominator] = 0, 0, [Num]/[Denom])`
- **CEILING/FLOOR with negative numbers**: Sign matters! -34 is actually SMALLER than -33 on the number line
- **Precision with very large numbers**: When displaying many decimal places, check for rounding artifacts (the course showed formatting to see all decimals)
- Forget to wrap entire math formula when changing data types: `FLOAT(REPLACE(...))` not `FLOAT(value) + REPLACE(...)`

---

## 🔗 Related Notes

- [[Logic & IF Functions]]
- [[String Functions]]
