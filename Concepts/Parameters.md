---
tags: [tableau, concepts, parameters, reference, expert]
type: reference
topic: Parameters
---

# Parameters

📍 **Course Sections:** 20 (Parameters)

> [!info] 📎 Official Reference
> [Create Parameters — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/parameters_create.htm)

> [!note] 🎬 What Jed Shows — Section 20 (Parameters)
> **At 20.2 (~0:00):** Jed right-clicks in the Data pane and selects **Create Parameter**. The dialog shows: Name, Data Type, Current Value, and Allowable Values (All / Range / List). He immediately says — *"a parameter on its own does nothing, you must wire it into a calculated field."*
>
> **At 20.3 (~2:22):** Jed right-clicks the newly created parameter → **Show Parameter Control**. A slider or input box appears on the right of the sheet. He moves the slider and nothing happens yet — then he wires it into a calculated field and the view responds. That sequence is the key moment to understand.
>
> **At 20.6 (~0:01):** Jed opens the calculation editor and types: `IF [Parameter] = "Sales" THEN [Sales] ELSE [Profit] END` — a real switch calculation wired to a String parameter. He changes the parameter dropdown → the chart flips between Sales and Profit values instantly. This is the "aha" for why parameters are powerful.

> **Parameters** are user-controlled variables that can be plugged into calculations, filters, and reference lines — making your dashboards dynamic without hard-coding values.

> [!note] From the Course
> The most powerful course use case: **Top N filtering**. Instead of hardcoding "top 10," wire a parameter so the stakeholder can adjust a slider from 1–50 and instantly see the top N — huge for exploratory analysis since they often don't know upfront if they want top 5, 10, or 20. Other course use cases: scatter plot axis-switching (X vs Y via parameter), date granularity (daily/weekly/monthly toggle), and dimension-switching (group by Region, Category, or Segment from one dropdown). Remember: **a parameter on its own does nothing** — it must be wired into a calculated field or filter to take effect.

---

## What Is a Parameter?

A parameter is a **single value** that the user can change via a control (dropdown, slider, input box). It's NOT a filter — it's an input variable that you wire into calculations.

**Think of it like:** A cell in Excel that a formula references. Change the cell, the formula result changes.

---

## Parameter Data Types

| Type | Use For |
|---|---|
| Integer | Whole number inputs (top N, year) |
| Float | Decimal inputs (threshold, multiplier) |
| String | Text options (metric name, category) |
| Boolean | On/Off toggles |
| Date | Date inputs |

---

## How to Create a Parameter

1. In the Data pane, click the dropdown arrow → **Create Parameter**
2. Give it a name (e.g., "Select Metric")
3. Choose data type
4. Set allowable values:
   - **All** — free input
   - **Range** — min/max/step (good for sliders)
   - **List** — pick from specific options
5. Set a default value
6. Click OK
7. **Wire it into a calculated field** — a parameter does nothing on its own!

---

## Wiring a Parameter into a Calculation

**Example — dynamic top N filter:**
```tableau
// Parameter: [Top N] — Integer, Range 1–20, default 10
RANK(SUM([Sales])) <= [Top N]
```
Use this as a filter (Table Calculation type).

**Example — switch between metrics:**
```tableau
// Parameter: [Select Metric] — String, List: "Sales", "Profit", "Quantity"
IF [Select Metric] = "Sales" THEN SUM([Sales])
ELSEIF [Select Metric] = "Profit" THEN SUM([Profit])
ELSE SUM([Quantity])
END
```

**Example — choose a dimension:**
```tableau
// Parameter: [Group By] — String, List: "Region", "Category", "Segment"
IF [Group By] = "Region" THEN [Region]
ELSEIF [Group By] = "Category" THEN [Category]
ELSE [Segment]
END
```

---

## Showing the Parameter Control

Right-click the parameter in the Data pane → **Show Parameter Control**

A control appears on the view. Format it via the dropdown arrow on the control:
- **Slider** — for numeric ranges
- **Single Value List** — radio buttons
- **Compact List** — dropdown
- **Type In** — free text box

---

## Parameters in Reference Lines

1. On a continuous axis, right-click → **Add Reference Line**
2. Set Value to your parameter
3. The reference line moves as the user changes the parameter

---

## Parameter Actions (Tableau 2019.2+)

Let a click on a chart update a parameter value automatically.

**Dashboard menu → Actions → Add Action → Change Parameter**

---

## ⚠️ Common Mistakes

- Creating a parameter but forgetting to wire it into a calculation — it does nothing on its own
- Using a String parameter but comparing to a field with different casing
- Setting parameter type to Integer when the field needs Float (decimals get truncated)

---

## 🔗 Related Notes

- [[Sets]]
- [[Filters]]
- [[LOD Expressions]]
