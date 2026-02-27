---
tags: [project-management, analyst, agile, waterfall, career]
type: reference
topic: Project Management
---

# 📋 Project Management for Data Analysts

📍 **Course Sections:** 47 (Project Management)

> [!info] 📎 Official Reference
> [Agile Overview — Atlassian](https://www.atlassian.com/agile)

> [!note] 🎬 What Jed Shows — Section 47 (Project Management)
> Jed frames the whole section around one scenario: *"You are now the lead data analyst for SpaceX."* He draws Waterfall on screen as a straight horizontal arrow: Phase 1 → Phase 2 → Phase 3 → Done. Then Agile as a loop: Sprint → Review → Sprint → Review → Done. His argument for Agile in analytics: *"stakeholders rarely know exactly what they want until they see a first version — so iterating in short sprints beats planning everything upfront."*
>
> The Impact vs Effort matrix is drawn as a live 2×2 on screen — the ASCII version in this note captures exactly what he shows. He then puts real SpaceX-style data tasks into each quadrant and asks you to prioritise. The key takeaway: always do the Quick Wins first (High Impact, Low Effort), and ruthlessly push back on Low Impact / High Effort requests.

🔗 Related: [[AI & ChatGPT]] · [[Core Tableau Concepts]]

---

## Why Analysts Need Project Management Skills

| Level | What Your Boss Does | What You Do |
|---|---|---|
| Graduate | Defines tasks, supervises, prioritises for you | Execute the assigned task |
| Junior Analyst | Less involvement — you own more steps | Manage your own workflow |
| Senior Analyst | Minimal involvement — you run the project | Requirements → design → delivery |

As you progress: less hand-holding, more ownership. Project management is what separates a good analyst from a great one.

---

## Management Methodologies

### Waterfall
- **Linear, sequential** — each phase must complete before the next begins
- Plan → Design → Build → Test → Deploy → Maintain
- **Best for:** Projects with fixed, well-understood requirements (e.g. regulatory reporting)
- **Risk:** If requirements change mid-project, it's expensive to go back

```
Phase 1 → Phase 2 → Phase 3 → Phase 4 → [Done]
```

### Agile
- **Iterative, flexible** — work in short sprints (1–2 weeks), review, adjust, repeat
- Requirements can evolve — feedback is built into the process
- **Best for:** Analytical projects where stakeholders don't fully know what they want upfront
- **Risk:** Scope can keep expanding if not managed (see: Scope Creep)

```
Sprint 1 → Review → Sprint 2 → Review → Sprint 3 → [Done]
```

> [!tip] As a data analyst, most of your work is closer to **Agile** — stakeholders refine their needs as they see outputs.

---

## Managing Scope Creep

**Scope creep** = when project requirements keep expanding beyond the original agreement.

Signs you're experiencing scope creep:
- "Can you just add one more thing?"
- Stakeholder keeps changing what they want after build begins
- Project never seems to finish

How to manage it:
1. **Document requirements upfront** — get sign-off before building
2. **Use a change request process** — new asks get scoped, timed, and approved separately
3. **Be clear about trade-offs** — adding X means delaying Y
4. **Say no respectfully** — *"That's a great idea — let's add it to the next sprint"*

---

## Prioritisation: Impact vs Effort Matrix

Plot tasks on a 2×2 grid to decide what to work on first:

```
HIGH IMPACT │ Quick Wins ★    │ Major Projects
            │ (Do these first)│ (Plan carefully)
            ├─────────────────┼─────────────────
LOW IMPACT  │ Fill-ins        │ Avoid / Delegate
            │                 │
            └─────────────────┴─────────────────
              LOW EFFORT         HIGH EFFORT
```

- **Quick Wins** (High Impact, Low Effort) → Do immediately
- **Major Projects** (High Impact, High Effort) → Schedule and plan
- **Fill-ins** (Low Impact, Low Effort) → Do when nothing else is urgent
- **Avoid** (Low Impact, High Effort) → Don't do; push back or delegate

---

## Designing for the Long Term

Short-term thinking: *"I'll just hardcode this value for now"*
Long-term thinking: *"What happens when the data changes? When a new stakeholder needs this?"*

Best practices:
- Build **generalised** solutions over **specific** ones wherever possible
- Document your work — future-you (and colleagues) will thank you
- Design data flows so they can be **rerun** without manual steps
- Avoid embedding assumptions that will break in 6 months

---

## Eliminating Waste in Analytics Projects

Common sources of waste:
- Building dashboards nobody uses → validate need with stakeholders first
- Re-cleaning the same data multiple times → build a reusable Prep flow
- Manual Excel exports that could be automated → build a data pipeline
- Waiting for data access → request it early, don't let it block your sprint

**Lean principle:** If it doesn't add value to the end user, question whether it needs to exist.

---

## Project Tracking & Communication

Keep stakeholders informed without overwhelming them:

| Tool | Use |
|---|---|
| Status update (weekly) | 1–2 sentences: what's done, what's next, any blockers |
| Kanban board (Trello, Jira) | Visual task tracker — To Do / In Progress / Done |
| Sprint review meeting | Show outputs, get feedback, reprioritise for next sprint |
| Requirements doc | Written agreement on what will be delivered — prevents scope creep disputes |

> [!tip] As a Data Analyst Lead (e.g. SpaceX scenario): you are responsible for tracking timelines, managing dependencies, and communicating risks upward. Learn to do this early — it will accelerate your career.

---

## Real-World Scenario: You Are the Lead Analyst
Imagine you've been hired as lead data analyst. Your responsibilities now include:
- Taking requirements from stakeholders directly (no filter)
- Deciding which methodology fits the project
- Estimating effort and setting timelines
- Managing what goes in scope vs what gets parked
- Communicating status to leadership

This is the reality of senior analyst roles — the technical work is only half the job.

---

## ⚠️ Common Mistakes

- Jumping into building before requirements are agreed → rework
- Not time-boxing tasks → analysis paralysis or endless refinement
- Treating all requests as equal priority → always doing urgent, never important
- Failing to communicate blockers early → stakeholders lose trust
- Building for the specific case when a general solution exists

---

## 🔗 Related Notes
- [[AI & ChatGPT]] — Using AI to speed up planning, documentation, and communication
- [[Core Tableau Concepts]] — How analytics projects connect to Tableau deliverables
