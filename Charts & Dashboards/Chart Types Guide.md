---
tags: [tableau, charts, reference, visualisation]
type: reference
topic: Chart Types
---

# Chart Types Guide

📍 **Course Sections:** 3 (Data Structure & Charts) · 7 (Visualizations & Functions) · 24 (Dashboard Design Elements) · 28 (Custom Visualizations)

> [!info] 📎 Official Reference
> [Which Chart — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/what_chart_example.htm)

> [!example] 📸 Screenshots
> ![[charts-show-me-panel.png]]
> *Show Me panel showing all available chart types*
>
> ![[charts-dual-axis-setup.png]]
> *Dual-axis chart with synchronised axes*
> ![[charts-scatter-plot.png]]
> *Scatter plot with a third dimension shown as colour or size*

> Quick guide to choosing the right chart and building it in Tableau.

---

## Core Philosophy

The instructor emphasizes that **four core visualizations solve 80-90% of visualization problems**: bar charts, column charts, line charts, and area charts. Effective data visualization is not about building complicated visualizations — it's about transmitting information clearly with minimal effort from the viewer.

> [!note] From the Course
> "A better visualization is something that if you give it to someone who is a complete idiot, they'll be like, Makes sense. It doesn't create any confusion or ambiguity." — Focus on simplicity first.

### Pre-Attentive Features

The human brain is evolved to detect changes in:
- **Length and size** (most effective for bar/column charts)
- **Color and contrast**
- **Orientation and position**

Use these to your advantage. Your visualizations should guide the eye naturally to the story you're telling without forcing extra cognitive effort.

---

## Choosing the Right Chart

| Question You're Answering | Best Chart |
|---|---|
| How does X change over time? | Line chart |
| How do items compare to each other? | Bar / Column chart |
| What's the part-to-whole breakdown? | Bar (stacked) or Pie |
| What's the distribution of values? | Histogram or Box plot |
| Is there a correlation between two variables? | Scatter plot |
| Where is this data geographically? | Map |
| What's the rank order? | Bar chart (sorted) |
| How does value flow or change step by step? | Waterfall chart |
| What's the progression over a hierarchy? | Treemap or Sunburst |
| How do things progress through stages? | Funnel chart |

---

## Bar & Column Charts

### Key Difference

- **Bar** — horizontal orientation, excellent for long category names (text reads naturally left-to-right)
- **Column** — vertical orientation, best for comparing items without text issues

> [!caution] Common Mistake
> **Never rotate column labels** on the X-axis. This forces viewers to spend extra cognitive energy interpreting results. Instead, convert to a horizontal bar chart. Every extra bit of effort a viewer must exert is an opportunity for them to tune out and lose trust in your work.

### Building in Tableau

**Minimum requirements:**
1. A **dimension** (to split/segment the data) — drag to Rows (for bars) or Columns (for columns)
2. A **measure** (the value being compared) — drag to Columns (for bars) or Rows (for columns)

**Example:** Category in Rows + Sales in Columns = horizontal bar chart

**Pro tip:** Always start by placing the measure first as a quality check. If your total is wrong at the start, you'll spot problems before adding dimensions.

### Formatting Tips

- **Keep bars the same colour** unless colour encodes meaning (e.g., profit vs loss)
- **Show value labels** on bars using the text encoding (T icon at top)
- **Sort by measure** for instant ranking and clarity
- When splitting data further (e.g., adding Sub-Category), use the **transpose button** to quickly switch between bar and column layouts

### Avoid

- 3D bars — they distort perception and mislead viewers about actual values
- Overly many dimensions causing visual clutter

> [!note] From the Course
> "You're not breaking Tableau if you put things in the wrong place—experiment! Tableau is very intuitive and will show you immediately if something doesn't work as intended."

---

## Line Charts

Best for continuous data, especially time series. The human eye is excellent at comparing lengths and orientations, making line charts highly effective.

### Building Line Charts

1. Place a **continuous date** on Columns (e.g., Month, Year on continuous axis — watch for green pills vs blue pills)
2. Place a **measure** on Rows (e.g., Sales, Profit)
3. Tableau automatically recognizes this as a line chart

### Formatting and Enhancements

**Colour and differentiation:**
- Drag a dimension into **Colour** to show multiple lines (e.g., Category)
- Drag the same dimension into **Rows** or **Columns** to separate lines into distinct panes

**Labels for clarity:**
- Drag the measure to **Label** for all data points
- Use **Min and Max** label option to show only peaks and valleys
- Use **Line Ends** to show only the starting and ending values
- Use **Selected** to allow viewers to interactively click and see specific values

### Advanced Techniques

**Dual Axis (overlay two measures):**
1. Drag first measure to Rows, then second measure to Rows as well
2. Right-click the second measure pill → **Dual Axis**
3. Right-click the right axis → **Synchronise Axes** (if scales should match)
4. **Critical:** Colour-code the axes to prevent misreading. If sales (orange) is on the right axis, make the right axis text orange

> [!caution] Dual Axis Risk
> Without synchronized axes, the same value can appear as 125,000 on one scale or 17,000 on another. Always verify scale and colour-code axis labels to avoid misleading stakeholders.

**Moving Average (smooth noisy data):**
- Place measure on Rows twice
- Right-click second instance → **Quick Table Calculation** → **Moving Average**
- Adjust the window size (default 2) to control smoothing
- Use reduced opacity on the original line to show underlying trend

**Running Total (cumulative growth):**
- Right-click measure → **Quick Table Calculation** → **Running Total**
- Creates a continuously climbing line showing cumulative values

---

## Scatter Plots

Show the relationship (correlation, clustering, outliers) between two measures.

### Building in Tableau

**Starting point — aggregated view:**
1. Double-click a measure (e.g., Profit) — creates a single point
2. Double-click a second measure (e.g., Sales) — still one point because both are aggregated

**Disaggregating to individual points:**
3. Drag a **dimension** to **Detail** to break down aggregation (e.g., Sub-Category, City, or Product)
   - This creates one point per dimension member, showing the relationship for each
4. Check the coordinates: Hover over individual points to verify the profit/sales pair

### Formatting and Enhancements

**Labeling and identification:**
- Drag the dimension to **Label** to show which point is which
- Drag different fields to Label for variety (e.g., show sales value instead of name)

**Colour and grouping:**
- Drag a dimension to **Colour** to visually separate categories
- Drag a dimension to **Columns** or **Rows** to split into separate scatter plots (useful for comparing patterns across segments)

**Sizing (bubble chart effect):**
- Drag a third measure to **Size** to represent a fourth dimension
- Makes the visualization more sophisticated: X-axis, Y-axis, size, and colour all encode different data

**Shape and opacity:**
- Use the **Marks** card to change shape from circle to square or other shapes
- Reduce opacity to show overlapping points (especially useful in crowded plots)
- Increase size to make points more visible

**Filtering outliers:**
- Right-click a point → **Exclude** to remove outliers that dominate the view
- This rescales the axes and reveals patterns in the bulk of the data

### Trend Lines and Pattern Recognition

- Add from the **Analytics** pane to show linear trends
- Scatter plots are far more useful than tables for spotting patterns, clusters, and outliers

> [!note] From the Course
> "A table showing the same coordinate pairs is nearly impossible to interpret. A scatter plot reveals patterns instantly because the human eye is excellent at detecting spatial relationships."

---

## Heat Maps / Crosstabs

- **Crosstab:** Text table — dimensions on Rows + Columns, measure as text
- **Heat Map:** Same structure but colour encodes the measure value
- Good for spotting patterns across two categorical dimensions

---

## Pie Charts

Use sparingly — only when you have 2–5 slices and part-to-whole is the story.

- Build: `SHOW ME` → Pie, or change Mark type to Pie
- Sort by value for clarity
- Show % labels, not raw numbers
- **Avoid:** More than 5 slices, 3D effects, exploded segments

---

## Maps

See [[Maps Guide]] for full detail.

---

## Histograms

Show distribution of a continuous measure using bins.

**Building:**
1. Right-click a measure → **Create → Bins** → set bin size
2. Drag the bin field to Columns (it becomes discrete)
3. Drag CNT([Field]) to Rows

---

## Box Plots

Show distribution with quartiles, median, and outliers.
Add from the **Analytics pane** or use `SHOW ME`.

---

## Waterfall Charts

Show how an initial value increases/decreases step-by-step to a final value.

**Building:**
1. Use a Gantt chart mark type
2. Create a running total with SUM([Value]) using table calc
3. Create a size field for each bar: `IF [Step] = "Total" THEN -SUM([Running Total]) ELSE SUM([Value]) END`

---

## Bump Charts

Show ranking changes over time.

1. RANK table calculation on Rows
2. Date on Columns
3. Dimension on Colour and Detail

---

## KPI / Scorecard Views

Show a single number with context.
- **BAN (Big Ass Number):** Single SUM on Text, formatted large
- **Sparkline:** Tiny line chart next to a number
- Add colour coding with IF logic in Colour

---

## Dual Axis Charts

Overlay two measures on one chart with independent axes.

1. Two measures on Rows (or Columns)
2. Right-click the second pill → **Dual Axis**
3. Right-click the right axis → **Synchronise Axes** (if scales should match)
4. Use separate Mark cards to control each axis independently

---

## ⚠️ Chart Anti-Patterns

- Pie charts with more than 5 slices
- 3D charts of any kind (distorts perception)
- Truncated Y axis starting at non-zero (misleads on magnitude)
- Rainbow colour schemes (use sequential/diverging palettes)
- Too many colours (limit to 6-7 max)

---

## 🔗 Related Notes

- [[Maps Guide]]
- [[Dashboard Design]]
- [[Core Tableau Concepts]]
