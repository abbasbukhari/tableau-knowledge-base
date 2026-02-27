---
tags: [tableau, cloud, reference]
type: reference
topic: Tableau Cloud
---

# Tableau Cloud Guide

📍 **Course Sections:** 29 (Administrator) · 30 (Creator) · 31 (Bridge Automation) · 32 (Consumer)

> [!info] 📎 Official Reference
> [Tableau Cloud — Tableau Help](https://help.tableau.com/current/online/en-us/to_start_page.htm)

> [!note] 🎬 What Jed Shows — Sections 29–32 (Tableau Cloud)
> **Cloud Home (Section 29):** Jed logs into Tableau Cloud in a browser — the home page has a left navigation panel (Home, Explore, Favourites, Recents, Collections) and a main content area showing published workbooks and data sources as tiles. He navigates to the Admin area to show user management and role assignment.
>
> **Published Dashboard in Browser (Section 30):** Jed opens a published workbook and the full interactive dashboard loads in the browser. Filters, actions, and tooltips all work exactly as they did in Desktop. He shows the toolbar: **Edit** (opens web editing mode), **Download** (PDF / image / crosstab), and **Subscribe** (scheduled email screenshots of the view).
>
> **Bridge (Section 31):** Jed shows the Tableau Bridge desktop app — a small tray application running on a machine inside the corporate network. On the Cloud side, the data source shows *"Connected via Bridge"* with a scheduled refresh configured. This is the solution when your database is behind a company firewall and Tableau Cloud can't reach it directly.

> Tableau Cloud (formerly Tableau Online) is the hosted version of Tableau Server. It hosts published workbooks, data sources, and flows so teams can access analytics from a browser.

> [!note] From the Course
> The Cloud section (Sections 29–32) covers the full ecosystem from four perspectives: **Administrator** (site setup, user management, security, governance), **Creator** (publishing dashboards and data sources, 4 deployment methods), **Bridge** (automating refresh of on-premises data without manual intervention), and **Consumer** (how end-users navigate, filter, subscribe, set alerts, and collaborate). Key real-world insight: in corporate environments, always publish data sources **separately** from workbooks — this enables multiple analysts to share the same source, avoiding duplicate data extracts and ensuring everyone sees the same numbers. Bridge is the tool that solves the "my data is on my company's internal server, not the cloud" problem.

---

## The Tableau Ecosystem

```
Tableau Desktop / Tableau Prep
        ↓  (publish)
Tableau Cloud / Tableau Server
        ↓  (view/interact)
Consumers (browser, mobile, embedded)
```

---

## Key Roles

| Role | What They Can Do |
|---|---|
| **Site Administrator** | Full control: users, permissions, site settings |
| **Creator** | Publish workbooks, create/edit in browser, manage data sources |
| **Explorer** | Interact with dashboards, use web edit (limited) |
| **Viewer** | View and filter dashboards, download data |

> [!tip] Licence cost scales with role
> Viewers are cheapest, Creators are most expensive. Assign the minimum role needed.

---

## Administrator Tasks

### Adding Users
- Individual: **Users tab → Add Users → enter email**
- Bulk: Upload a CSV with user details

### Site Roles
Assign roles in **Users → edit user → Site Role**. Role determines what menus and capabilities the user sees.

### Permissions
Set at the project or workbook level:
- **Deny** overrides **Allow** — if a user is in two groups with conflicting permissions, Deny wins
- Inherit permissions from project where possible — easier to maintain

### Monitoring Site Health
- **Status page** (Admin area): view job queues, extract refresh status, flow runs
- **Activity Log**: audit trail of who did what
- **Recommendations tab**: Tableau flags potential issues

---

## Creator Tasks

### Deploying a Dashboard (4 Methods)

| Method | When to Use |
|---|---|
| **Publish from Desktop** | First publish, or when Desktop is available |
| **Download local copy → edit → re-publish** | Update existing workbook |
| **Edit directly on Cloud** | Quick text/filter changes, no Desktop needed |
| **Bridge (Live connection)** | When data lives behind a firewall |

### Live vs Extract in Cloud

| | Live | Extract |
|---|---|---|
| Always current | ✅ | Needs scheduled refresh |
| Works without Bridge | Depends on source | ✅ (data is in cloud) |
| Performance | Source-dependent | Fast |

### Updating an Existing Workbook
**Option 1:** Republish from Desktop with same name → check "Overwrite"
**Option 2:** Download a local copy → edit → republish

---

## Tableau Bridge

**When you need it:** Your data lives inside a corporate network (behind a firewall) and Tableau Cloud can't reach it directly.

**How it works:**
1. Install Tableau Bridge on a computer inside the network
2. Configure data source connections through Bridge
3. Bridge relays queries from Cloud to the on-premise data

**Bridge manages:**
- Live queries (passes through in real-time)
- Extract refreshes (scheduled through Cloud, executed by Bridge)

---

## Consumer Tasks

### Interacting with Dashboards
- **Filters:** Use filter controls to narrow data
- **Actions:** Click marks to trigger filter/highlight actions
- **Custom Views:** Save your filter selections → share with others via URL

### Subscriptions
Receive a scheduled screenshot of a view in your email.
**Bell icon → Subscribe → set schedule**

### Alerts
Get notified when a measure crosses a threshold.
**Bell icon → Create Alert → set condition and frequency**

### Downloading Data
From a view: **Download → Crosstab (Excel), PDF, Image, Data**

### Web Edit
Explorers can do light editing in the browser: **Edit button** on a workbook.
Limited compared to Desktop — good for quick additions.

---

## Front Door Request Process (Governance)

A structured way for consumers to request new analytics:
1. Consumer fills out a **request form** (Word doc or JIRA ticket)
2. Creator reviews feasibility, estimates effort
3. Work is prioritised using **Impact vs Effort matrix**
4. Creator builds and publishes
5. Consumer validates and signs off

---

## Data Governance Principles

- **Single source of truth:** Publish shared data sources — multiple workbooks connect to one approved source
- **Certified data sources:** Mark sources as "Certified" to signal they're trusted
- **Release cycle:** Tableau Cloud updates every few weeks — test workbooks after updates
- **Lineage tracking:** Cloud shows which workbooks use which data sources

---

## ⚠️ Common Mistakes

- Publishing extracts without setting a refresh schedule — data goes stale
- Not setting permissions at the project level — have to manage per-workbook
- Using Live connection when Bridge isn't stable — extracts are more reliable
- Sharing workbook links without checking the recipient has access

---

## 🔗 Related Notes

- [[Dashboard Design]]
- [[Core Tableau Concepts]]
- [[Tableau Prep Guide]]
