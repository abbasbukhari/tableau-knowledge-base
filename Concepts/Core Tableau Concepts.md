---
tags: [tableau, concepts, reference, beginner]
type: reference
topic: Core Concepts
---

# Core Tableau Concepts

📍 **Course Sections:** 2 (Introduction) · 3 (Data Structure & Charts) · 4 (Data Control) · 18 (Expert Intro)

> [!info] 📎 Official Reference
> [Getting Started — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/getstarted_viz.htm)

> [!example] 📸 Screenshots
> ![[core-interface-overview.png]]
> *Tableau Desktop interface — Dimensions vs Measures pane on the left*
>
> ![[core-show-me-panel.png]]
> *Show Me panel with chart type options highlighted*
>
> ![[core-marks-card.png]]
> *Marks card showing Colour, Size, Label, Detail, Tooltip slots*

> The foundational ideas you need to understand before everything else makes sense.

---

## Dimensions vs Measures

| | Dimension | Measure |
|---|---|---|
| **Colour** | Blue | Green |
| **Type** | Qualitative / Categorical | Quantitative / Numerical |
| **Role** | Creates headers, rows, columns, colours | Gets aggregated (summed, averaged, etc.) |
| **Examples** | Region, Product Name, Date | Sales, Profit, Quantity |
| **Default** | Shown as-is | Auto-aggregated (usually SUM) |

> [!tip] You can move fields between dimensions and measures
> Right-click a field → **Convert to Dimension / Measure**. This changes how Tableau treats it.

> [!note] From the Course
> The simplest mental model: **measures are numbers you do math on; dimensions are everything else**. Tableau automatically separates them by colour, making it visually obvious which is which.

---

## Discrete vs Continuous

| | Discrete | Continuous |
|---|---|---|
| **Colour** | Blue pill | Green pill |
| **Appearance in view** | Creates **headers** (buckets) | Creates an **axis** (range) |
| **Dates** | Show as labels: "Q1 2023", "January" | Show on a number line |
| **Numbers** | Treated as categories | Treated as a range |

**How to switch:** Right-click a pill → **Discrete** or **Continuous**

**Why it matters:**
- Discrete date → bar chart with each month as a column header
- Continuous date → line chart with a time axis

---

## Rows vs Columns Shelf

- **Columns shelf** → controls the X axis
- **Rows shelf** → controls the Y axis
- Drag a **dimension** → creates headers/categories
- Drag a **measure** → creates an axis with values

---

## Marks Card

Controls the visual properties of your chart:
- **Colour** — segment by a dimension or shade by a measure
- **Size** — scale marks by a measure
- **Label** — show values on marks
- **Detail** — add a dimension to increase granularity without visual change
- **Tooltip** — what appears on hover
- **Shape** — for scatter/shape charts

---

## Aggregation

Every measure placed in the view is **automatically aggregated** at the granularity defined by the dimensions in the view.

```
View has: [Region] + SUM([Sales])
→ Sales is summed per Region

View has: [Region] + [Sub-Category] + SUM([Sales])
→ Sales is summed per Region AND Sub-Category combination
```

**Changing the aggregate:** Click the measure pill → change SUM to AVG, COUNT, etc.

> [!note] From the Course
> **Why aggregate?** It's computationally more efficient to show a bar chart than individual rows of data. Your job as an analyst is to **compress the data and extract insights** — not dump the entire dataset on your stakeholder. Think of it as actionable data vs raw data.

> [!warning] Common mistake
> Never show all rows as a table visualization — it forces your stakeholder to do the analysis work for you. Always aggregate and summarize first.

---

## Granularity

The more dimensions you add to the view, the more granular (detailed) the data becomes.

```
Region only          → 4 rows (one per region)
Region + Category    → 12 rows (3 categories × 4 regions)
Region + Category + Sub-Cat → many more rows
```

---

## Live vs Extract Connections

| | Live | Extract |
|---|---|---|
| **Data** | Queries source in real-time | Snapshot stored locally |
| **Speed** | Slower (depends on source) | Faster |
| **Always current** | Yes | No — needs manual/scheduled refresh |
| **Works offline** | No | Yes |
| **Best for** | Live dashboards, small data | Large datasets, sharing, publishing |

> [!note] From the Course
> **Extract files are proprietary Tableau Hyper format** — a special optimized file format that's much faster to query than the original source. Think of it as the data wearing different clothes, still the same data but in a faster format.

> [!warning] Security consideration
> If you extract data from a secure source (like a military database), you've created a copy outside that secure location. Always check with your IT team before extracting sensitive data — they may have policies against it or require restricted access to extract files.

> [!tip] Data source refresh
> If you delete an extract file by accident, Tableau will ask you to either locate it, regenerate it from the live source, or switch back to live connection. If your data changes in the source, refresh the extract to see the latest values.

---

## The Show Me Panel

Click **Show Me** (top-right) to see which chart types are recommended based on what you've selected in the Data pane. Tableau highlights the best options.

---

## Speed to Solution: Why Tableau Matters

> [!note] From the Course
> The real skill in Tableau isn't knowing every feature — it's **speed to solution**. A stakeholder asks "what are profits by region and category?" and you deliver it in seconds. In Excel, this would take minutes. This is why Tableau professionals earn significantly more ($120–$140K starting vs Excel-only ~$100K). The tool lets you iterate rapidly: boss says "make it green" → click click → done. You can't do that in Excel.

---

## Tableau vs Excel: The Real Difference

| Aspect | Excel | Tableau |
|---|---|---|
| **File integrity** | Easy to corrupt; sharing creates version control hell | Single source of truth on Tableau Online |
| **Scale** | Hundreds of thousands rows → painful | Designed for millions of rows |
| **Collaboration** | File passing nightmare | Real-time cloud sharing with permissions |
| **Data protection** | All data visible to anyone with file | Can restrict data by user row-level security |

> [!note] From the Course
> Tableau sits **on top of** your data. Your Excel file stays untouched—all analysis happens in Tableau. If you close the workbook without publishing, the raw data is unaffected. It's one-way: data flows into Tableau, not the other way around.

---

## 📽️ Key Lectures

| Section | Lecture | Title |
|---|---|---|
| 2 | `2.5` | Quick Tableau Demo |
| 3 | `3.5` | Tableau Interface Explained |
| 3 | `3.15` | SHOW ME + Pie Charts and Basic Formatting |
| 4 | `4.3` | Splitting, Renaming Fields, Data Type Changes |
| 4 | `4.4` | Live vs Extract Connections |
| 18 | `18.1` | Introduction to Expert |
| 18 | `18.3` | Data Sets Explored |
| 18 | `18.4` | Mentality of Big Data Sets |

---

## 🔗 Related Notes

- [[Discrete vs Continuous Dates]]
- [[Filters]]
- [[Aggregates]]
