---
tags: [tableau, maps, reference, visualisation]
type: reference
topic: Maps
---

# Maps Guide

📍 **Course Sections:** 7 (Visualizations, Functions & Maps) · 17 (Advanced Maps)

> [!info] 📎 Official Reference
> [Build Maps — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/maps_build.htm)

> [!example] 📸 Screenshots
> ![[maps-basic-geographic.png]]
> *Basic map with filled regions or geographic dot markers*

> [!note] 🎬 What Jed Shows — Section 17 (Advanced Maps)
> **Custom Regions (17.4, ~0:01):** Jed Ctrl+clicks multiple states on the map to select a cluster, right-clicks → **Group** → names the group (e.g. "East Coast"). The grouped states become a new dimension and Tableau colour-codes them as a distinct region. This is how you build sales territories or custom reporting zones directly in Tableau without touching the data.
>
> **Dual Axis Map (17.6, ~0:02):** Jed says *"we're going to do dual maps"* — he duplicates the Latitude pill on the Rows shelf, right-clicks the second one → **Dual Axis**. Now there are two independent Marks cards: one set to Filled Map (coloured regions), one set to Circle (dot markers at city level). The result is dots overlaid on filled state boundaries — the most information-dense map type in Tableau.

> Tableau has powerful built-in mapping. Here's everything you need to set up, customise, and troubleshoot maps.

> [!note] From the Course
> The Advanced Maps section (Section 17) is one of the most comprehensive in the course. It covers: editing unrecognised locations manually, background map layers (adding terrain, streets, satellite), custom geographic regions drawn directly on the map, choropleth colouring, dual axis maps (e.g., circles on top of a filled map), pie charts on a map, shape marks, small multiples, density/heatmap views, and annotations. Key workflow tip: always assign the correct **geographic role** to your field first (City, State, Country, Postcode, Lat/Long) — if Tableau can't geocode it, use Edit Locations to fix manually.

---

## Map Types

| Type | Mark Type | Use When |
|---|---|---|
| **Symbol / Dot Map** | Circle | Showing values at specific locations |
| **Filled / Choropleth Map** | Filled Map | Showing values per region (colour-coded) |
| **Density Map** | Density | Showing concentration / hotspots |
| **Dual Axis Map** | Two layers | Combining symbols + filled regions |
| **Pie Map** | Pie | Showing composition at each location |
| **Map with Shapes** | Shape | Custom icons at locations |

---

## Prerequisites

Tableau recognises geographic fields automatically and shows a globe icon.

**Recognised types:**
- Country, State/Province, City, Postcode/ZIP, Latitude, Longitude
- Airport codes, Metropolitan areas

**If not recognised:**
- Right-click field → **Geographic Role** → assign the correct role
- Or: Edit the field in Data pane → Geographic Role

---

## Building a Basic Dot Map

1. Double-click a **geographic field** (e.g., State) — Tableau auto-builds a map
2. Drag a **measure** to Size or Colour for visual encoding
3. Adjust mark size in the Marks card

---

## Building a Filled (Choropleth) Map

1. Double-click a geographic field
2. Change Mark type to **Filled Map** (from the Marks card dropdown)
3. Drag a measure to Colour
4. Edit the colour palette: click the Colour legend → Edit Colours

---

## Setting Up Custom Regions

1. Hold Ctrl and click multiple marks on the map
2. Right-click → **Group** → name the group
3. The group becomes a new dimension you can use for colour/filter

---

## Map Layers & Background

**Map menu → Map Layers** — turn on/off:
- Streets, Highways, City labels
- Coastlines, Country borders
- Terrain, Satellite imagery

**Map menu → Background Maps** → choose:
- Tableau (default), Satellite, Dark, Light, None

---

## Editing Locations (Fixing Unrecognised Places)

Map menu → **Edit Locations** → manually match unrecognised values to known places.

---

## Dual Axis Map

Show two layers on the same map (e.g., state boundaries + city dots).

1. Build a map with State (Filled Map)
2. Duplicate the Latitude field on Rows
3. Right-click the second Latitude → **Dual Axis**
4. Use separate Mark cards: one for Filled, one for Circle
5. Right-click map → **Fix Axes** so they align

---

## Density Maps

1. Change Mark type to **Density**
2. Works best with many overlapping points (lat/long data)
3. Adjust intensity and radius in Marks card

---

## Multiple Maps (Small Multiples)

Drag a dimension to **Columns** or **Rows** while a map is on the sheet — Tableau creates a panel of maps, one per dimension value.

---

## ⚠️ Common Mistakes

- **Unknown locations** — Tableau can't map values it doesn't recognise; use Edit Locations
- **Wrong geographic role** — "Victoria" as a city vs as a state → assign correct role
- **All points in the ocean** — lat/long reversed; check that Longitude is on Columns, Latitude on Rows
- **Filled map showing all one colour** — the geographic level is too high; drill down (e.g., Postcode instead of Country)

---

## 🔗 Related Notes

- [[Chart Types Guide]]
- [[Core Tableau Concepts]]
