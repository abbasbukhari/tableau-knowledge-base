---
tags: [tableau, concepts, sets, reference, expert]
type: reference
topic: Sets
---

# Sets

📍 **Course Sections:** 21 (Sets)

> [!info] 📎 Official Reference
> [Create Sets — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/sortgroup_sets_create.htm)

> [!note] 🎬 What Jed Shows — Section 21 (Sets)
> **Groups vs Sets intro:** Jed opens a map of Australia with a dot per postcode. He Ctrl+clicks a cluster of dots, clicks the paperclip icon → names it "West" — that's a Group, static and manual. Sets go further: they're dynamic (top N by sales), they produce an In/Out flag you can use in calculations, and they can be combined using Venn diagram logic.
>
> **At 21.3 (~0:01):** Jed right-clicks a dimension in the Data pane → **Create Set**. The dialog has three tabs: **General** (manually tick members), **Condition** (formula or aggregate rule), **Top** (top/bottom N by a measure). He creates a "Top 10 Customers by Sales" set using the Top tab.
>
> **At 21.3 (~1–2 min):** Jed drags the set into the view — the chart instantly splits into **In** (the top 10 customers) and **Out** (everyone else). Two distinct bars or rows, making it immediately clear how the top segment compares to the rest.
>
> **At 21.4 (~6:08):** Jed says *"that's our Venn diagram"* — he's combined two sets and the view shows three groups: members shared by both sets (intersection), members only in Set 1, and members only in Set 2.

> **Sets** define a named subset of dimension members (In or Out). They're like custom groups that can be static or dynamic, and can be used in calculations, filters, and combined with other sets.

> [!note] From the Course
> The instructor starts with a recap of **Groups** to clarify the difference. Groups example: a map of Australia with a dot per postcode — you highlight a region of dots, click the paperclip, and name it "West." That's a group — a manual, static label. Sets go further: they're dynamic (can update based on conditions like "top 10 by sales"), they produce an In/Out flag you can use in calculations, and they can be combined with other sets using Venn diagram logic (union, intersection, difference). Sets + downstream analysis + set actions = one of the most interactive features in Tableau.

---

## In vs Out

A set splits dimension members into exactly two states:
- **In** — members meeting the set condition
- **Out** — all others

When you use a set in the view, Tableau shows "In" and "Out" by default — you can rename these via the set's display options.

---

## Creating a Set

**Right-click a dimension** in the Data pane → **Create → Set**

| Method | Description |
|---|---|
| **General** | Manually pick specific members |
| **Condition** | Dynamically include members meeting a formula or aggregate condition |
| **Top** | Dynamically include top/bottom N by a measure |

---

## Static vs Dynamic Sets

| | Static (General) | Dynamic (Condition / Top) |
|---|---|---|
| **Members change** | Never — fixed list | Yes — update as data changes |
| **Use when** | Known, fixed groups | Performance thresholds, top N |

---

## Using a Set in the View

- **Drag to Colour** — colours marks In/Out
- **Drag to Filter** — filter to only In members (right-click → Show In/Out → In)
- **Drag to Rows/Columns** — splits view by In/Out
- **Use in a calculation:**
```tableau
IF [My Set] THEN "In Group" ELSE "Out of Group" END
```

---

## Combined Sets (Venn Diagram Logic)

Combine two sets based on their overlap:

1. Right-click either set → **Create Combined Set**
2. Choose the logic:

| Option | Returns |
|---|---|
| All members in both sets | Union (∪) |
| Shared members only | Intersection (∩) |
| Members in Set 1 except Set 2 | Difference (Set1 − Set2) |

---

## Set Actions (Dashboard Interactivity)

Let users click marks to define what's "In" the set.

**Dashboard menu → Actions → Add Action → Change Set Values**

When a user clicks a mark → that member becomes "In" the set → all calculations and views using that set update instantly.

> [!tip] Sets + Actions = powerful interactivity
> Example: Click a customer in one chart → all other charts highlight/filter to that customer's orders.

---

## Sets vs Groups vs Filters

| Tool | What It Does | Dynamic? |
|---|---|---|
| **Group** | Combines multiple members into one | No |
| **Filter** | Hides data from the view | Can be |
| **Set** | Tags members as In/Out, usable in calcs | Yes |

---

## Combining Sets with Parameters

Use a parameter to let users choose which set or which top-N threshold to use.

```tableau
// Parameter: [Top N Customers] = 10
// Set: Top Customers (Top N by Sales, using [Top N Customers] parameter)
// Result: user adjusts parameter → set updates → view updates
```

---

## ⚠️ Common Mistakes

- Forgetting that sets only work on **dimensions**, not measures
- Using a static set when you need it to update — use a Condition or Top set instead
- Not connecting a Set Action to the right sheet

---

## 🔗 Related Notes

- [[Parameters]]
- [[Filters]]
- [[LOD Expressions]]
