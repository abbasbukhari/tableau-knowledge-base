---
tags: [tableau, prep, projects, expert, cloud]
type: reference
topic: Tableau Prep
---

# 🛠️ Tableau Prep — Advanced Projects & Expert

📍 **Course Sections:** 42 (Project 3: Aircraft Maintenance) · 43 (Expert: Cloud Integration & Data Products)

> [!info] 📎 Official Reference
> [Publish Flows — Tableau Help](https://help.tableau.com/current/prep/en-us/prep_publishserversite.htm)

> [!note] 🎬 What Jed Shows — Sections 42–43 (Advanced Prep & Cloud)
> **Aircraft Project Flow (Section 42):** Jed's canvas has a complex multi-branch flow — multiple Input steps (one per data table), Clean steps on each branch, then Joins pulling the branches together, then Aggregate steps reducing to the right grain, then a final Output. The visual tells you the full story of the data pipeline at a glance — something an Excel workbook of the same complexity could never show you.
>
> **Publishing to Cloud (Section 43):** Jed goes to **File → Publish Flow** in Prep Builder, selects the Tableau Cloud project, and the flow appears in Tableau Cloud under the Flows tab. He then opens the flow settings → **Schedule** to configure an automated refresh — hourly, daily, or weekly. Once scheduled, the flow runs automatically and all dashboards connected to that data source update without any manual steps.

> Covers Sections 42 & 43: Data Analysis Project 3 (Aircraft Maintenance) and Prep Expert (Cloud Integration & Data Products)

🔗 Related: [[Tableau Prep Guide]] · [[Tableau Cloud Guide]] · [[Joins, Unions & Relationships]]

---

## ✈️ Section 42 — Data Analysis Project 3: Aircraft Maintenance

### Project Brief
- **Client:** Skylink Aviation — mixed fleet of short-haul and long-haul aircraft
- **Goal:** Preventative maintenance analysis — identify aircraft/components overdue for service or approaching service limits
- **Service triggers:** Number of flights since last service OR total flight hours accumulated (whichever comes first — same concept as a car service interval)

### Key Analysis Steps

| Step | Task | Technique |
|---|---|---|
| 1 | Clean Component ID & Assembly ID | String cleaning, SPLIT, REPLACE |
| 2 | Clean Component Grade & Last Service Date | Date formatting, MAKEDATE |
| 3 | Determine Latest Service Events | Aggregation on dates, MAX |
| 4 | Clean Service Intervals Data | Data type standardisation |
| 5 | Clean Service Dates | DATEDIFF, date parsing |
| 6 | Latest Service Requirements | JOIN on component + service table |
| 7 | Overdue Aircraft | Filter: current date > next service due date |
| 8 | Critical Components Prioritisation | Calculated field ranking by overdue severity |
| 9 | Approaching Service Limit | Filter: within threshold of service limit |
| 10 | Component Fail History | Multi-stage clean + date analysis |

### Real-World Analyst Lessons
- Stakeholders have different styles — some are data-driven, some qualitative; adapt your questions accordingly
- Always ask stakeholders: *"What is your wish list of things you want to know from the data?"* — then map feasibility
- Time-box projects: you can't spend unlimited time on each; prioritise high-impact analysis questions first

---

## ☁️ Section 43 — Tableau Prep Expert: Cloud Integration & Data Products

### Publishing Dashboards to Tableau Cloud — Two Methods

| Method | Description | Pros | Cons |
|---|---|---|---|
| **Embedded** | Dashboard + data source published as one unit | Simple, quick | Data locked to one dashboard — no reusability |
| **Separate** | Data source published independently; dashboard connects to it | Multiple dashboards can share one source | Slightly more setup |

> [!tip] Best Practice
> Always publish the **data source separately** in a corporate environment. This enables reusability — other analysts can connect their own dashboards to the same source without needing a copy.

### Publishing a Data Source in Tableau Desktop
1. **Server → Publish Data Source** (not Publish Workbook)
2. Select project/folder on Tableau Cloud
3. Set permissions as required
4. Once published, go to **Tableau Cloud → All Data Sources** to verify

### Connecting Desktop to a Published Source
1. Open Tableau Desktop → Connect → **Tableau Server/Cloud**
2. Log in → Browse to the published data source
3. The cloud icon ☁️ replaces the local file icon — confirms it's live

### Scheduling Flows with Prep
- Requires **Data Management Add-On** in Tableau Cloud
- Once a flow is published: Tableau Cloud → Flow → Schedule
- Can schedule by hour, day, or week
- Flow runs automatically and refreshes the published data source

### What is a Data Product?
- A **specific, reusable, governed dataset** built for a defined business purpose — not just a one-off export
- **Specific solution:** Built for one team's exact needs (fast, but not reusable)
- **Generalised solution:** Designed so multiple teams can connect and use the same source
- Best practice: aim for **generalised** wherever possible to maximise ROI of your Prep work

### Building a Data Product (End-to-End Flow)
1. Build individual cleaned/transformed tables in Prep
2. Deploy each table as a published data source to Cloud
3. Connect Tableau Desktop dashboards to those published sources
4. When source data changes, the flow re-runs and all dashboards update automatically

### Making Safe Changes to a Live Model
- Never edit the live published source directly in production
- Duplicate the flow → make changes → test → replace the original
- Use version naming: `Orders_v1`, `Orders_v2`

> [!warning] Common Mistake
> Publishing a flow to Cloud doesn't mean it auto-runs — you must **schedule it** or trigger it manually. Without scheduling, the data goes stale.

---

## ⚠️ Common Mistakes

- Embedding data sources in dashboards instead of publishing separately → kills reusability
- Not setting up scheduling after deploying a flow → data never refreshes
- Editing live flows without a backup → risk of breaking production dashboards
- Skipping stakeholder requirements gathering → building the wrong output

---

## 🔗 Related Notes
- [[Tableau Prep Guide]] — Core Prep skills (Sections 33–41)
- [[Tableau Cloud Guide]] — Cloud setup, admin, Bridge, consumer roles
- [[Joins, Unions & Relationships]] — Used heavily in Projects 2 & 3
