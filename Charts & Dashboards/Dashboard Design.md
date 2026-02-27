---
tags: [tableau, dashboard, design, reference]
type: reference
topic: Dashboard Design
---

# Dashboard Design

📍 **Course Sections:** 8 (Dashboard Designs) · 24 (Design Elements) · 25 (Dashboard Objects) · 26 (Dashboard Actions) · 27 (Tableau Stories)

> [!info] 📎 Official Reference
> [Create Dashboards — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/dashboards_create.htm) · [Dashboard Actions — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/actions_filter.htm) · [Create Stories — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/story_create.htm)

> [!example] 📸 Screenshots
> ![[dashboard-canvas-layout.png]]
> *Dashboard canvas showing tiled vs floating container layout*
> ![[dashboard-action-filter-dialog.png]]
> *Add Action dialog — filter action setup between sheets*

> [!note] 🎬 What Jed Shows — Tableau Stories (27.10, ~0:01)
> Jed says *"we're going to start combining things into a story"* and is on the Story canvas. A grey navigator bar sits at the top with numbered/named story point boxes — like browser tabs or a slideshow. Click a box to jump to that story point, click **+** to add a new one, and rename each inline. The full story build workflow (wrap each sheet in a dashboard first → set Fit to Story → snapshot filtered states) is detailed in the section below.

> Principles, layout strategies, and actions for building clear, interactive Tableau dashboards.

> [!note] From the Course
> The instructor's dashboard framework: **three tiers**. Tier 1 is the high-level KPIs and headline numbers (what executives see first). Tier 2 is the breakdown — by region, by category, by time. Tier 3 is the detail — the drilldown tables and specific numbers. Structure your dashboard so eyes flow top to bottom through the tiers naturally. Key principle: "Exploratory dashboards let the user investigate freely; explanatory dashboards tell a specific story." Know which one you're building before you start. The course also covers white space as a design tool — it's not wasted space, it guides the eye and reduces cognitive load.

---

## Design Principles

### Exploratory vs Explanatory
| Type | Purpose | Design approach |
|---|---|---|
| **Exploratory** | Let users find their own insights | Many filters, details on demand, flexibility |
| **Explanatory** | Tell a specific story | Guided, minimal noise, clear visual hierarchy |

### The 3-Second Rule
A viewer should understand the main message within 3 seconds. If they can't, simplify.

### Visual Hierarchy (Tier System)
Arrange elements by importance:
1. **Tier 1 (Top/Hero)** — KPI scorecards, the "so what" number
2. **Tier 2 (Middle)** — Primary charts that explain the KPIs
3. **Tier 3 (Bottom/Detail)** — Supporting detail, table, breakdown

---

## Layout

### Tiled vs Floating

| | Tiled | Floating |
|---|---|---|
| **Snaps to grid** | Yes | No |
| **Resizes automatically** | Yes | No |
| **Overlapping** | No | Yes |
| **Use for** | Clean, structured layouts | Overlays, callout boxes, decorative elements |

### Containers
- **Horizontal container** — items inside align side by side
- **Vertical container** — items stack top to bottom
- Nest containers to build complex layouts
- Use **Blank** objects as spacers for padding

### White Space
Use blank objects and padding to give elements room to breathe. Crowded dashboards are hard to read.

---

## Dashboard Objects

| Object | Use For |
|---|---|
| **Sheet** | Your worksheets |
| **Text** | Titles, annotations, labels |
| **Image** | Logos, icons, background imagery |
| **Horizontal/Vertical container** | Grouping and layout |
| **Blank** | Spacing/padding |
| **Web Page** | Embedding a URL |
| **Extension** | Third-party add-ons |
| **Button** | Navigation, show/hide, download |

---

## Dashboard Actions

Actions make dashboards interactive. Set up via **Dashboard menu → Actions → Add Action**.

### Filter Action
Clicking a mark in one sheet filters other sheets.

| Setting | Effect |
|---|---|
| Run action on: Hover | Filters as mouse moves |
| Run action on: Select | Filters on click |
| Run action on: Menu | Shows in tooltip as a link |
| Clearing selection: Show all | Removes filter when deselected |
| Clearing selection: Keep filtered | Maintains last filter |
| Clearing selection: Exclude all | Hides everything when deselected |

**Best practice:** Use "Show all values" as the clearing behaviour for most cases.

### Highlight Action
Highlights matching marks in other sheets without filtering out the rest.

### URL Action
Opens a URL based on a field value (e.g., click a product → open its webpage).

### Go to Sheet Action
Navigates to another dashboard or sheet.

### Change Parameter Action
Clicking a mark updates a parameter value.

### Change Set Values Action
Clicking a mark adds/removes from a set.

---

## Navigation

Use **Button** objects to navigate between dashboards:
1. Insert → Button → Go to Sheet
2. Style the button (image or text label)
3. Add a tooltip for clarity

For **Show/Hide** panels (e.g., a filter drawer):
1. Float a container with filters
2. Add a Button → Show/Hide Containers
3. Select the container to toggle

---

## Applying Filters to Multiple Sheets

Right-click a filter on the sheet → **Apply to Worksheets** → **Selected Worksheets** → check the sheets that should respond.

---

## Sizing & Mobile

**Dashboard menu → Device Layouts** — create separate layouts for Desktop, Tablet, Phone.

**Dashboard Size:**
- Fixed: pixel dimensions — consistent but not responsive
- Automatic: scales to window — can cause layout shifts
- Range: min/max bounds

---

## 📖 Tableau Stories

> Stories sit one level above dashboards. The hierarchy is: **Sheets → Dashboards → Stories**. A story assembles dashboards into a guided, presentation-style narrative with navigation buttons at the top.

> [!note] From the Course
> Jed uses a KPMG public dashboard as the gold standard example — it mixes charts, text annotations, and navigation in a polished sequence. His point: if nine candidates bring a plain dashboard and you bring a story, it's a no-brainer. Stories are also how you distinguish yourself once you're already employed and want to advance.

---

### When to Use Stories

| Use Case | Why Stories Work |
|---|---|
| Stakeholder presentation | Guide a non-data audience through findings step by step |
| Job interview showcase | Stands out dramatically vs. a flat dashboard |
| Exploratory → Explanatory handoff | Start with exploration, then lock the narrative for comms |

---

### How to Build a Story

1. **Build your sheets** as normal
2. **Wrap each sheet in a dashboard** — even single sheets. Reason: if a stakeholder asks to add something later, it's one change in the dashboard instead of rebuilding the whole story structure
3. **Hide used sheets** (right-click → Hide) to keep the workbook clean and avoid hunting for the right sheet
4. **Create a Story** — click the Story button (third mode button, after Sheet and Dashboard)
5. **Size the story** — set your pixel dimensions based on your screen
6. **Fit dashboards to the story** — go into each dashboard → Size → Fixed → **Fit to Story 1**. This means if you ever resize the story, all dashboards update automatically
7. **Add story points** — drag dashboards into each story point, reorder as needed

> [!tip] Lifecycle Design
> Always think: "If my stakeholder asks me to change something, how much work does that create?" Wrapping sheets in dashboards and using Fit to Story means one change cascades — rather than manually updating every dashboard individually.

---

### Story Snapshots — The Hidden Trick (27.13)

> This is one of the most powerful and least-known features in Tableau.

**The problem it solves:** A stakeholder wants to see the same dashboard filtered 10 different ways — normally that means building 10 separate dashboards.

**The solution:**

1. Build one exploratory dashboard with filters and **Use as Filter** enabled on each chart
2. Create a Story containing that dashboard
3. Apply a filter combination (e.g., click "United States" → everything filters)
4. Click the **capture/snapshot button** (the small button in the story point caption bar — easy to miss)
5. A new story point is created as a **frozen snapshot** of that filtered state
6. Repeat for each filtered view — you can generate dozens of views instantly

**Managing snapshots:**

| Action | How |
|---|---|
| Name a snapshot | Click the caption bar and type |
| Update a snapshot | Re-filter the dashboard → click the update button (shows a glow) |
| Delete a snapshot | Hover over the story point → click the X |
| Reset all snapshots | Click the reset button (first icon in story point bar) |

> [!warning]
> The snapshot capture button is hidden in the caption area of the story point — most people never find it. Once you know it, you can deploy 20–30 filtered dashboard views in minutes without building any new dashboards.

---

- Too many filters overwhelming the user — use actions instead
- Mismatched colour schemes across sheets — set a consistent palette
- No clear visual hierarchy — user doesn't know where to look first
- Floating everything — makes maintenance very difficult
- Not testing on target screen size

---

## 📽️ Key Lectures

| Section | Lecture | Title |
|---|---|---|
| 8 | `8.1` | Dashboard Actions — Example 1 |
| 24 | `24.4` | Dashboard Planning with MS Paint |
| 24 | `24.12` | Filters or Visualisations for Better User Experience |
| 25 | `25.1` | Tiled and Floating Containers and Sheets |
| 25 | `25.10` | Navigation Menu and Buttons |
| 25 | `25.11` | The Importance of White Space — Blanks and Padding |
| 25 | `25.13` | Download Buttons — PDF, Crosstab, PPT, Image |
| 26 | `26.6` | Building Action Filters from Scratch |
| 26 | `26.9` | Actions instead of Filters |
| 27 | `27.1` | Tableau Story Telling |
| 27 | `27.10` | Building your First Story |
| 27 | `27.13` | Using Stories to Build the Fastest Dashboards Ever |

---

## 🔗 Related Notes

- [[Chart Types Guide]]
- [[Core Tableau Concepts]]
- [[Parameters]]
- [[Sets]]
