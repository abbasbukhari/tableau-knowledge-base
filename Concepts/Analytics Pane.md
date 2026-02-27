---
tags: [tableau, concepts, analytics, reference, expert]
type: reference
topic: Analytics Pane
---

# Analytics Pane

📍 **Course Sections:** 23 (Analytics Pane In Detail)

> [!info] 📎 Official Reference
> [Reference Lines & Analytics Pane — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/reference_lines.htm)

> [!note] 🎬 What Jed Shows — Section 23 (Analytics Pane)
> **At 23.1 (~0:02):** Jed says *"this is now the analytics pane section"* and clicks the **Analytics** tab at the top of the left panel (next to the Data tab). The pane opens with three groups: **Summarize** (reference lines, bands, distributions, totals), **Model** (trend lines, forecasting), and **Custom** (reference lines from a field). Everything here is pure drag-and-drop — no calculated fields needed.
>
> **At 23.4 (~0:01):** Jed drags **Average Line** from the pane directly onto a bar chart — a horizontal reference line appears instantly at the average value with a label. He then drags **Median Line** alongside it and explains: use Average for normally distributed data, use Median when data is skewed (like salaries or house prices where a few extreme values distort the average).
>
> **At 23.13 (~0:00):** Jed drags **Trend Line** onto a scatter plot — a diagonal best-fit line appears through the data points. He right-clicks the line → **Describe Trend Line** to reveal R² and p-value. He explains: R² close to 1 = strong relationship; p-value below 0.05 = statistically significant.

> [!example] 📸 Optional Screenshot
> - `![[analytics-pane-open.png]]` ← *The Analytics tab open on the left panel showing Summarize, Model, and Custom sections*

> The Analytics pane (next to Data pane) adds statistical overlays and reference elements to your charts — no calculated fields needed.

> [!note] From the Course
> The Analytics pane is your **on-the-fly analysis tool**. Working live with a stakeholder and they ask "what's the average?" — bang, drag and drop, done. No formula needed, no new sheet. The course covers every element of this pane in detail, including warnings around subtotals and grand totals (they behave unexpectedly with certain aggregations), and when to choose Average vs Median lines based on data distribution.

---

## Accessing the Analytics Pane

Click the **Analytics** tab next to the **Data** tab at the top of the left panel.

---

## What You Can Add (Drag onto Chart)

### Reference Lines
A horizontal or vertical line at a fixed value, average, median, or parameter value.

- **Value options:** Constant, Average, Median, Min, Max, Percentile, Totals, or a **Parameter**
- **Scope:** Per Table, Per Pane, or Per Cell
- **Formatting:** Line style, label, tooltips

> [!tip] Linking a Parameter to a Reference Line
> Create a float/integer parameter → set the reference line value to that parameter → show the parameter control. Users can drag the line interactively.

---

### Reference Bands
A shaded region between two reference lines.
- Use for target ranges (e.g., "acceptable zone")
- Configurable fill colour and opacity

---

### Distribution Bands
Automatically calculated statistical bands:
- **Percentiles** — shade top/bottom quartiles
- **Standard Deviation** — shade ±1, ±2 SD from the mean
- **Confidence Intervals** — shade the confidence interval

---

### Average / Median Lines
Quick statistical reference — drag **Average Line** or **Median Line** directly onto the chart.

**Average vs Median:**
| | Average | Median |
|---|---|---|
| Affected by outliers | Yes — heavily | No — robust |
| Use when | Normal distribution | Skewed data |
| Example | Salary (can be skewed by executives) | Home prices |

---

### Trend Lines

Drag **Trend Line** onto the chart to show mathematical best-fit lines.

| Type | Formula | Use When |
|---|---|---|
| Linear | y = mx + b | Steady, consistent growth/decline |
| Logarithmic | y = a·ln(x) + b | Growth that slows over time |
| Exponential | y = a·e^(bx) | Accelerating growth |
| Power | y = a·x^b | Scaling relationships |
| Polynomial | Higher-degree curves | Complex patterns |

Right-click a trend line → **Describe Trend Line** for the R² value, p-value, and formula.

---

### Forecasting

Drag **Forecast** onto a time-series chart.

- Tableau uses **Exponential Smoothing** automatically
- Shows predicted values with confidence bands
- Right-click → **Forecast → Describe Forecast** for model details
- **Requirements:** Need a date dimension and at least 5 data points

---

### Box Plots

Drag **Box Plot** onto a chart (works best on scatter plots or disaggregated views).

Shows:
- Median line
- IQR box (25th–75th percentile)
- Whiskers (1.5× IQR)
- Outlier dots beyond whiskers

---

### Clusters

Tableau auto-groups marks into clusters using k-means.

1. Drag **Cluster** onto the chart
2. Choose number of clusters (or let Tableau decide)
3. Each cluster gets a colour and a name
4. You can save the cluster as a group

---

### Totals

From the Analytics pane, drag **Totals** → choose:
- Row Grand Totals
- Column Grand Totals
- Subtotals

Or: **Analysis menu → Totals → Show Row Grand Totals / Column Grand Totals**

---

## ⚠️ Common Mistakes

- Trend lines on bar charts (they work but are often misleading — use line charts)
- Forecasting with too few data points (need seasonal data to detect patterns)
- Using Average when data is skewed — Median is more representative

---

## 🔗 Related Notes

- [[Core Tableau Concepts]]
- [[Chart Types Guide]]
- [[Table Calculations]]
