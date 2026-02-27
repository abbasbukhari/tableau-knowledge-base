---
tags: [tableau, map, coverage, reference]
type: map
---

# 📚 Course Coverage Map

> Every section of the Tableau course mapped to your knowledge base notes.
> Each section now includes a summary of what Jed actually teaches.
> Use this to track what's covered, where to find it, and how topics connect.

**Legend:** ✅ Covered &nbsp;|&nbsp; ⚠️ Partially covered &nbsp;|&nbsp; ❌ No note yet

---

## ⚡ Tableau Desktop — Quick Start Guide

| # | Section Name | Your Note(s) | Status |
|---|---|---|---|
| 1 | Updates, Announcements and Support | *(admin only)* | — |
| 2 | Introduction, Demo, Pricing & Install | [[Core Tableau Concepts]] | ✅ |
| 3 | Data Structure, Interface and Charts | [[Core Tableau Concepts]] · [[Chart Types Guide]] · [[Dashboard Design]] | ✅ |

### Section Summaries

**Section 1 — Updates, Announcements and Support**
Jed explains where to find downloadable resources and files for each section, how to submit student questions (with screenshots for faster help), and how to use ChatGPT as a support tool when stuck on Tableau problems.

**Section 2 — Introduction, Demo, Pricing & Install**
Jed introduces himself (232K+ Udemy students, teaching since 2013), gives a quick live demo of what Tableau can do, and walks through the full Tableau platform — Public vs. Desktop, pricing options, student licences, and how to install the right version. He also explains what it means to be a data analyst and gives realistic salary expectations.

**Section 3 — Data Structure, Interface and Charts (Accelerator)**
Jed loads the Superstore dataset and explains the Tableau interface: dimensions vs. measures, the Show Me panel, and how Tableau auto-aggregates data. He builds bar charts, column charts, line charts, area charts, pie charts, running totals, moving averages, and a dual-axis chart, finishing with a full beginner dashboard — all in one accelerator session designed to get you productive in under two hours.

---

## 🟢 Tableau Desktop — Beginner

| # | Section Name | Your Note(s) | Status |
|---|---|---|---|
| 4 | Data Control and Preparation | [[Core Tableau Concepts]] · [[Data Cleansing]] | ✅ |
| 5 | Grouping, Sorting, Aggregations and Heat Maps | [[Aggregates]] · [[Core Tableau Concepts]] | ✅ |
| 6 | Filtering Dates, Measures and Strings | [[Filters]] · [[Discrete vs Continuous Dates]] | ✅ |
| 7 | Visualizations, Functions, Maps and Density Plots | [[Chart Types Guide]] · [[Math Functions]] · [[Logic & IF Functions]] · [[Maps Guide]] | ✅ |
| 8 | Dashboard Designs and Assignments | [[Dashboard Design]] | ✅ |

### Section Summaries

**Section 4 — Data Control and Preparation**
Jed teaches data cleansing at the source level: splitting fields with automatic and custom delimiters, renaming fields, changing data types, and setting geographic roles. He also explains live vs. extract connections — why extracts are faster for large datasets and how they affect security and refresh scheduling.

**Section 5 — Grouping, Sorting, Aggregations and Heat Maps**
Jed covers manual, alphabetical, and field-based sorting and shows when to use each with stakeholders in mind. He builds crosstabs and heatmaps from scratch using text placement and colour encoding, then demonstrates row totals, column totals, subtotals, and grand totals — plus COUNT, MIN, MAX, AVERAGE, MEDIAN, and COUNTD aggregations.

**Section 6 — Filtering Dates, Measures and Strings**
Jed introduces the full filtering toolkit: keep-only vs. exclude, dragging non-visible fields to the filter shelf, discrete date filtering (right-click-drag method), continuous date ranges, relative date filters, aggregate vs. row-level measure filtering, pre-filtering for performance, and string filters with wildcard, condition, and display options.

**Section 7 — Visualizations, Functions, Maps and Density Plots**
Jed teaches dual-axis charts (synced and independent scales), scatter plots in three configurations, the ZN() null-handling function, basic arithmetic formulas, number formatting, hierarchies for maps, and geographic visualizations with dots and boundaries. He finishes with density plots showing geographic data concentration through colour intensity.

**Section 8 — Dashboard Designs and Assignments**
Jed builds multi-sheet interactive dashboards using dashboard actions — clicking one chart filters others. He demonstrates adding filter controls, applying a single filter across multiple sheets simultaneously, and walks through three progressively complex dashboard assignments to solidify the concepts.

---

## 🟡 Tableau Desktop — Intermediate

| # | Section Name | Your Note(s) | Status |
|---|---|---|---|
| 9 | Data Cleansing, Preparation and File Storage | [[Data Cleansing]] · [[Pivot vs Table Structure]] | ✅ |
| 10 | Numerical and Text-Based Cleansing Techniques | [[String Functions]] | ✅ |
| 11 | Structure, Pivots, Tables and Connections | [[Pivot vs Table Structure]] | ✅ |
| 12 | Mathematical Operators and Functions | [[Math Functions]] | ✅ |
| 13 | Logic Analysis (IF Functions and Variations) | [[Logic & IF Functions]] | ✅ |
| 14 | Date-Based Analysis | [[Date Functions]] · [[Discrete vs Continuous Dates]] | ✅ |
| 15 | Quick Table Calculations | [[Table Calculations]] | ✅ |
| 16 | Advanced Filtering | [[Filters]] | ✅ |
| 17 | Advanced Maps | [[Maps Guide]] | ✅ |

### Section Summaries

**Section 9 — Data Cleansing, Preparation and File Storage**
Jed explains why data quality matters before any analysis begins: he performs a visual inspection identifying gaps, missing values, and pivot structures. He walks through a metric comparison technique to verify Tableau reads data consistently with the source, and covers how to manage multiple data source connections in a single workbook (Replace Data Source, Replace References).

**Section 10 — Numerical and Text-Based Cleansing Techniques**
Jed teaches the full suite of string manipulation functions on real sales data: SPLIT() with automatic and custom delimiters, LEFT(), RIGHT(), MID(), LENGTH(), FIND(), FINDNTH(), REPLACE(), CONTAINS(), STARTSWITH(), ENDSWITH(), TRIM(), LTRIM(), RTRIM(), UPPER(), LOWER(), and PROPER(). He pairs each with practical examples of when you'd actually need it in a cleaning scenario.

**Section 11 — Structure, Pivots, Tables and Connections**
Jed explains the physical difference between pivoted (wide) and unpivoted (tall/normalized) table structures and why Tableau prefers tall data. He demonstrates the conversion both ways, warns about the aggregate pitfall that catches out beginners when pivoting, and sets up dual connections — one pivoted, one unpivoted — to show what each enables and limits.

**Section 12 — Mathematical Operators and Functions**
Jed covers INT() for integer conversion, ROUND() with decimal precision control, CEILING() and FLOOR(), ABS(), SIGN(), POWER(), SQRT(), and trigonometric functions (SIN, COS, TAN, DEGREES, RADIANS). He also covers logarithms. The focus is knowing which function to reach for and understanding operator precedence in calculated fields.

**Section 13 — Logic Analysis (IF Functions and Variations)**
Jed builds up conditional logic from scratch: Boolean operators (=, >, <, <>) applied to strings, measures, and dates; IF vs. IIF syntax; row-level vs. aggregate-level application; AND and OR combinations; nested IF statements; ELSEIF; CASE functions; and special logic functions ZN(), IFNULL(), ISNULL(), and NOT(). Assignments reinforce each layer.

**Section 14 — Date-Based Analysis**
Jed revisits discrete vs. continuous dates with new combinations, then teaches DATEPART() for extracting year/month/day components, MAKEDATE() for cleaning incomplete dates, DATEDIFF() for calculating time between two dates, DATEADD() for shifting dates forward or backward, fiscal year start configuration, and TODAY()/NOW() for real-time date calculations.

**Section 15 — Quick Table Calculations**
Jed demonstrates the full range of quick table calculations: difference, percentage difference, percent of total, running total, moving average, rank, percentile, compound growth rate, YTD total, YoY growth, and YTD growth. He explains table/pane/cell directions, warns about a common mistake with direction settings, and builds dual-axis charts to combine calculations visually.

**Section 16 — Advanced Filtering**
Jed teaches top/bottom filtering by field aggregate or custom formula, condition filters, wildcard filters, and combination filters. He then demonstrates context filters — applying a row-level filter before other calculations run — and explains the performance and accuracy implications of filter order on complex views.

**Section 17 — Advanced Maps**
Jed teaches editing locations and building geographic hierarchies (country → state → postcode), map best practices (dos and don'ts), background layer customisation, custom region creation with groups, dual-axis maps with pie charts, maps combined with shape marks, and splitting maps using dimensions. He revisits density plots and covers annotations.

---

## 🔴 Tableau Desktop — Expert

| # | Section Name | Your Note(s) | Status |
|---|---|---|---|
| 18 | Introduction and Data Set | [[Core Tableau Concepts]] | ✅ |
| 19 | Unions, Joins and Relationships | [[Joins, Unions & Relationships]] | ✅ |
| 20 | Parameters | [[Parameters]] | ✅ |
| 21 | Sets | [[Sets]] | ✅ |
| 22 | Level of Detail (LODs) | [[LOD Expressions]] | ✅ |
| 23 | Analytics Pane In Detail | [[Analytics Pane]] | ✅ |
| 24 | Dashboard Design Elements | [[Dashboard Design]] · [[Chart Types Guide]] | ✅ |
| 25 | Dashboard Objects | [[Dashboard Design]] | ✅ |
| 26 | Dashboard Actions | [[Dashboard Design]] | ✅ |
| 27 | Tableau Stories | [[Dashboard Design]] | ✅ |
| 28 | Custom Visualizations | [[Chart Types Guide]] | ✅ |

### Section Summaries

**Section 18 — Introduction and Expert Data Set**
Jed introduces the expert dataset (a larger, messier, multi-table dataset) and explains the mindset shift required for big data: you validate first, assume nothing, and test every join and union before building any visualisation. He previews the topics ahead — unions, joins, relationships, parameters, sets, LODs, analytics pane, and dashboard design — and why each one matters in professional settings.

**Section 19 — Unions, Joins and Relationships**
Jed teaches three union methods (manual, wildcard, connection-level) and explains how mismatched or missing fields are handled. He then covers inner, left, outer, and full joins with detailed validation steps — checking row counts and numerical totals at each stage to catch duplication. One-to-one vs. many-to-many join scenarios are covered with a real example of unintended duplicate rows. The section finishes with Relationships as the modern, safer alternative to joins, and Jed builds a full data model combining joins, relationships, and unions together.

**Section 20 — Parameters**
Jed introduces parameters as user-controlled inputs that change what a dashboard shows at runtime. He builds float, range, string, and list parameters, applies them to IF functions for measure switching, dimension switching, scatter plots, data granularity control, and filter interactions. He also demonstrates using dashboard Actions to change parameter values through clicks.

**Section 21 — Sets**
Jed explains sets as a more flexible grouping mechanism where items can belong to multiple sets (unlike standard groups). He demonstrates creating sets from visualisations, using sets in crosstabs, combining sets with Venn diagram logic to find shared vs. unique members, using sets in downstream calculated fields, combining sets with parameters, and controlling sets with Actions.

**Section 22 — Level of Detail (LODs)**
Jed introduces FIXED, INCLUDE, and EXCLUDE LOD expressions — the most powerful and most misunderstood feature in Tableau. He works through 15 real case studies: unique model lines per vendor, minimum first purchase dates, classification with tolerance thresholds, data-set-level aggregates, date comparisons, user-choice exclusion comparisons, double FIXED LODs, proportionality calculations, and fixing grand total behaviour when filters are applied.

**Section 23 — Analytics Pane In Detail**
Jed covers every tool in the Analytics pane: constant reference lines, average/min/max lines, median with quartiles, confidence intervals, distribution bands, reference bands, box plots, and trend lines (linear, logarithmic, power). He explains when to use median vs. average, how to interpret confidence intervals, and how to build trendlines that hold up statistically.

**Section 24 — Dashboard Design Elements**
Jed teaches dashboard design philosophy: exploratory vs. explanatory analysis, minimising chart clutter, and choosing the right chart for the message. He covers area chart best practices, filters vs. visualisations for user experience, dashboard planning (even using MS Paint as a wireframing tool), hierarchy maps, and builds a full corporate-style dashboard with intentional styling.

**Section 25 — Dashboard Objects**
Jed explains tiled vs. floating containers, how to organise layouts with padding and white space, item hierarchy in the object panel, image editing tricks in Microsoft Excel for dashboard assets, AI-generated images with MidJourney, navigation menus and buttons, download buttons (PDF, crosstab, PPT, image), and the Ask Data natural language feature.

**Section 26 — Dashboard Actions**
Jed uses an IMDB Top 250 movie dataset to build a polished multi-visual dashboard, then wires it together entirely with action filters — replacing traditional filter controls with click interactions. He demonstrates building action filters from scratch, resetting actions, and deploying dashboards with actions to Tableau Cloud.

**Section 27 — Tableau Stories**
Jed introduces Tableau Stories as a presentation layer that sits above dashboards and lets you guide an audience through a data narrative. He builds story points combining dashboards, text overlays, and navigation, and demonstrates how stories can also serve as the fastest way to build new dashboards by assembling existing views into a new sequence.

**Section 28 — Custom Visualizations**
Jed builds histograms with custom bins, scatter plots overlaid on maps, multi-dimensional scatter plots, a KPI chart comparing actuals vs. forecast with conditional colour coding, word clouds, jitter plots (for showing distribution without overplotting), tree maps with hierarchies, and a full corporate metrics dashboard combining multiple chart types.

---

## ☁️ Tableau Cloud

| # | Section Name | Your Note(s) | Status |
|---|---|---|---|
| 29 | Part 1: Administrator | [[Tableau Cloud Guide]] | ✅ |
| 30 | Part 2a: Creator | [[Tableau Cloud Guide]] | ✅ |
| 31 | Part 2b: Bridge Automation | [[Tableau Cloud Guide]] | ✅ |
| 32 | Part 3: Consumer | [[Tableau Cloud Guide]] | ✅ |

### Section Summaries

**Section 29 — Tableau Cloud: Administrator**
Jed explains the Tableau Cloud architecture: how creators, the server, and consumers interact, and why moving to cloud replaces email-based dashboard distribution. He covers site creation using Cloud Manager, the difference between Tableau Cloud and Tableau Server (data sovereignty), site roles, security practices, governance case studies (good and bad), and the Tableau release cycle.

**Section 30 — Tableau Cloud: Creator**
Jed covers the creator's role on Tableau Cloud — deploying dashboards from local files, managing data sources and refresh strategies, and updating existing dashboards using two different methods. He emphasises avoiding technical debt by planning data architecture before publishing and explains the challenge of balancing speed-to-delivery with long-term maintainability.

**Section 31 — Tableau Cloud: Bridge Automation**
Jed explains Tableau Bridge as the tool that keeps local data sources synced to the cloud without manual republishing. He demonstrates scheduling incremental and full data refreshes, managing Bridge jobs and tasks, site management and status monitoring, and a Tier System design for categorising dashboards by audience and criticality.

**Section 32 — Tableau Cloud: Consumer**
Jed covers the consumer experience: navigating the Tableau Cloud interface (hierarchy, search, data sources, favourites), the Data Guide feature, personalised views for independent exploration, alert configuration for threshold-based notifications, Tableau Comments for collaboration, and a digital front-door request process using JIRA for managing dashboard requests at scale.

---

## 🛠️ Tableau Prep — Beginner

| # | Section Name | Your Note(s) | Status |
|---|---|---|---|
| 33 | Introduction | [[Tableau Prep Guide]] | ✅ |
| 34 | Loading Data | [[Tableau Prep Guide]] | ✅ |
| 35 | Custom Calculations | [[Tableau Prep Guide]] · [[String Functions]] · [[Date Functions]] · [[Math Functions]] | ✅ |
| 36 | Aggregates | [[Tableau Prep Guide]] · [[Aggregates]] | ✅ |
| 37 | Pivot | [[Tableau Prep Guide]] · [[Pivot vs Table Structure]] | ✅ |
| 38 | Unions | [[Tableau Prep Guide]] · [[Joins, Unions & Relationships]] | ✅ |
| 39 | Joins | [[Tableau Prep Guide]] · [[Joins, Unions & Relationships]] | ✅ |

### Section Summaries

**Section 33 — Tableau Prep: Introduction**
Jed explains why manual Excel cleaning fails at scale: no audit trail, not reproducible, and impossible to hand off. Tableau Prep solves this with a visual, step-by-step pipeline that is fully documented, reversible, and shareable — making it the professional standard for data preparation before analysis.

**Section 34 — Tableau Prep: Loading Data**
Jed teaches loading CSV files into Prep with delimiter recognition (comma, pipe, percentage, custom), explains text qualifiers for handling delimiters inside data values, demonstrates the Prep interface for connecting multiple file sources, covers updating connections, and explains the Tableau Online ecosystem from a corporate perspective.

**Section 35 — Tableau Prep: Custom Calculations**
Jed covers calculated fields inside Prep: renaming fields, organising steps, splitting fields (automatic vs. custom), manual row renaming and grouping, basic arithmetic, and then string functions (LEFT, RIGHT, MID, nested combinations, FIND). He demonstrates date conversion using DATEPART, MAKEDATE, MAKEDATE with MAKETIME nested together, and shows how to preview calculations in Tableau Desktop before committing them in Prep.

**Section 36 — Tableau Prep: Aggregates**
Jed teaches aggregation in Prep including grouping by multiple fields simultaneously (e.g., person + item type), applying aggregates of aggregates for two-level rollups, and the tricky cases where adding more grouping dimensions changes your output granularity — illustrated with an assignment walkthrough.

**Section 37 — Tableau Prep: Pivot**
Jed covers the advantages and disadvantages of pivot vs. table structures in Prep, demonstrates pivoting off calculated fields, walks through an iterative assignment solution showing pivot combined with performance calculations and average age across dimensions, and covers rounding techniques for cleaner aggregated output.

**Section 38 — Tableau Prep: Unions**
Jed demonstrates union solutions comparing manual file-by-file unions with wildcard automation, explains the wildcard pattern's advantage for datasets that grow over time (new files are automatically included), covers mismatched fields with merge options, and shows how Prep scales for continuous data ingestion pipelines.

**Section 39 — Tableau Prep: Joins**
Jed teaches one-to-one joins in Prep, explains why multi-field joins generate duplicates with an Excel-based example, demonstrates left, inner, and right joins for handling each duplicate scenario, and covers the advanced technique of splitting a flow into separate branches — one for aggregation, one for pivoting — then rejoining at matching granularity to avoid accidental row duplication.

---

## 🛠️ Tableau Prep — Data Analysis Projects & Expert

| # | Section Name | Your Note(s) | Status |
|---|---|---|---|
| 40 | Data Analysis Project 1 | [[Tableau Prep Guide]] | ✅ |
| 41 | Data Analysis Project 2 | [[Tableau Prep Guide]] | ✅ |
| 42 | Data Analysis Project 3 | [[Tableau Prep - Advanced Projects & Expert]] | ✅ |
| 43 | Expert — Prep + Cloud Integration | [[Tableau Prep - Advanced Projects & Expert]] | ✅ |

### Section Summaries

**Section 40 — Data Analysis Project 1**
Jed runs a full end-to-end Prep project: unioning retail transaction datasets across multiple stores, cleaning mobile numbers, performing multi-stage aggregation by customer, filtering unnecessary fields early for performance, and segmenting customers by spending patterns. The focus is on building a clean, well-labelled flow that another analyst could pick up and follow.

**Section 41 — Data Analysis Project 2**
Jed works through an aircraft maintenance preventive analysis project, demonstrating Tableau Prep's full audit trail and step-by-step visibility. He cleans component grades, service dates, and calculates time-based fields, emphasising how Prep's visual pipeline makes complex multi-stage data transformations both explainable to stakeholders and reproducible by teammates.

**Section 42 — Data Analysis Project 3**
Advanced multi-source data preparation project combining multiple data transformation techniques from across the Prep curriculum — covered in [[Tableau Prep - Advanced Projects & Expert]].

**Section 43 — Expert: Prep + Cloud Integration**
Expert-level integration of Tableau Prep flows with Tableau Cloud publishing, automated refresh scheduling, and end-to-end pipeline management — covered in [[Tableau Prep - Advanced Projects & Expert]].

---

## 📊 Data Analyst Essentials

| # | Section Name | Your Note(s) | Status |
|---|---|---|---|
| 44 | SQL in One Hour | [[SQL Basics]] | ✅ |
| 45 | Introduction to ChatGPT | [[AI & ChatGPT]] | ✅ |
| 46 | AI-Powered SQL with ChatGPT | [[AI & ChatGPT]] | ✅ |
| 47 | Project Management | [[Project Management]] | ✅ |

---

## 📊 Coverage Summary

| Group | Sections | Status |
|---|---|---|
| Quick Start (1–3) | 3 sections | ✅ Covered |
| Beginner (4–8) | 5 sections | ✅ Covered |
| Intermediate (9–17) | 9 sections | ✅ Covered |
| Expert (18–28) | 11 sections | ✅ Covered |
| Tableau Cloud (29–32) | 4 sections | ✅ Covered |
| Tableau Prep (33–41) | 9 sections | ✅ Covered |
| Prep Projects & Expert (42–43) | 2 sections | ✅ Covered |
| Data Analyst Essentials (44–47) | 4 sections | ✅ Covered |

**47 of 47 sections covered** by your current knowledge base.

---

## 🔗 How the Topics Connect

This section maps out how sections build on each other — useful when you want to understand why something is placed where it is, or when reviewing a topic and wondering what else to revisit.

---

### 🧱 The Foundation Layer *(Sections 2–8)*

Everything in the course builds on three core ideas introduced early:

**Dimensions vs. Measures** (Section 3) → feeds into Aggregations (5), Filters (6), Table Calculations (15), LODs (22), and Analytics Pane (23). If you're confused in any of those sections, come back here.

**Aggregation** (Section 5) → directly extends into Quick Table Calculations (15), LODs (22), and Prep Aggregates (36). The concept of "what level is this data at?" runs through the entire course.

**Filters** (Sections 6 & 16) → connect to Parameters (20), Sets (21), LODs (22), and Context Filters (16). Advanced filtering is really just controlled aggregation at different levels.

---

### 🔧 The Cleansing Chain *(Sections 4, 9, 10, 11 → Prep 33–39)*

Data cleansing appears twice — once in Tableau Desktop and again more rigorously in Tableau Prep:

```
Section 4 (Basic Splits, Data Types)
    ↓
Section 9 (Inspection, Multiple Connections)
    ↓
Section 10 (String Functions: LEFT, RIGHT, MID, FIND, REPLACE…)
    ↓
Section 11 (Pivot vs Table Structure)
    ↓
Tableau Prep 33–39 (All of the above, but in a pipeline with audit trail)
```

The string functions you learn in Section 10 reappear in Prep Section 35. The pivot theory from Section 11 reappears in Prep Section 37. Prep is the professional-grade version of what Desktop taught you manually.

---

### 📐 The Functions Ladder *(Sections 12 → 13 → 14 → 15 → 22)*

Calculated fields escalate in complexity across the course:

```
Math Functions (12) — basic operators
    ↓
Logic / IF Functions (13) — conditional logic
    ↓
Date Functions (14) — time-based logic
    ↓
Table Calculations (15) — calculations across rows (running totals, rank, YoY)
    ↓
LOD Expressions (22) — calculations at a chosen granularity level
```

Each level assumes the previous. LODs (22) are the hardest precisely because they combine aggregation logic (5), conditional thinking (13), and an understanding of how Tableau's row model works — all at once.

---

### 🗺️ Maps & Charts Progression *(Sections 3, 7 → 17 → 28)*

Chart types appear in three waves:

- **Section 3**: Bar, column, line, area, pie, running total, moving average, dual-axis — the everyday toolkit
- **Section 7**: Scatter plots, density plots, map basics — extending beyond standard charts
- **Section 17**: Advanced maps — dual-axis maps, pie-on-map, shape maps, custom regions
- **Section 28**: Custom charts — histograms, jitter plots, word clouds, KPI charts, tree maps

When you want to build a chart you haven't seen before, check Section 28 first, then 17.

---

### 🎛️ The Expert Trio *(Sections 20, 21, 22)*

Parameters, Sets, and LODs are the three tools that separate beginner from expert Tableau users. They solve related problems and are often used together:

| Tool | What it controls |
|---|---|
| **Parameters** (20) | What the user chooses to look at (dynamic inputs) |
| **Sets** (21) | Which data members are "in" or "out" (dynamic grouping) |
| **LODs** (22) | What level of detail a calculation runs at (granularity control) |

They combine powerfully: a Parameter can control a Set (Section 21.8); a Set can drive an LOD filter; an LOD can feed a Parameter-driven calculation. These three sections are worth reviewing together.

---

### 📊 Dashboard Progression *(Sections 8 → 24 → 25 → 26 → 27)*

Dashboards are introduced early and get more sophisticated over time:

```
Section 8 (Beginner): Basic multi-sheet dashboard with filter actions
    ↓
Section 24 (Expert): Design philosophy, planning, styling, chart selection
    ↓
Section 25 (Expert): Tiled vs. floating containers, white space, objects, buttons
    ↓
Section 26 (Expert): Action filters replacing traditional filters — full interactivity
    ↓
Section 27 (Expert): Stories — assembling dashboards into a narrative presentation
```

If a dashboard feels cluttered, revisit Section 24. If the layout is messy, Section 25. If filters feel clunky, Section 26. If you need to present findings, Section 27.

---

### ☁️ Desktop → Cloud → Prep Pipeline *(Sections 3–28 → 29–32 → 33–43)*

The three major tools in the course form a professional data pipeline:

```
Tableau Prep (33–43)          ← Clean and shape your data
        ↓
Tableau Desktop (3–28)        ← Analyse and visualise it
        ↓
Tableau Cloud (29–32)         ← Publish and share with your organisation
```

Jed teaches Desktop first (skills you can see immediately), then Cloud (how organisations deploy), then Prep (the professional-grade input). In real life, Prep runs first. Understanding all three means you can manage the full lifecycle of a dashboard — from raw data to published, automated report.

---

## 🔗 All Knowledge Base Notes

**Functions**
[[String Functions]] · [[Math Functions]] · [[Date Functions]] · [[Logic & IF Functions]] · [[Aggregates]] · [[Table Calculations]] · [[LOD Expressions]]

**Concepts**
[[Core Tableau Concepts]] · [[Discrete vs Continuous Dates]] · [[Filters]] · [[Joins, Unions & Relationships]] · [[Parameters]] · [[Sets]] · [[Analytics Pane]]

**Charts & Dashboards**
[[Chart Types Guide]] · [[Maps Guide]] · [[Dashboard Design]]

**Data Preparation**
[[Data Cleansing]] · [[Pivot vs Table Structure]]

**Tableau Prep**
[[Tableau Prep Guide]] · [[Tableau Prep - Advanced Projects & Expert]]

**Tableau Cloud**
[[Tableau Cloud Guide]]

**Data Analyst Essentials**
[[SQL Basics]] · [[AI & ChatGPT]] · [[Project Management]]
