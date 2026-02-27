---
tags: [chatgpt, ai, sql, prompting, data-analyst]
type: reference
topic: AI Tools
---

# 🤖 AI & ChatGPT for Data Analysts

📍 **Course Sections:** 45 (Introduction to ChatGPT) · 46 (AI-Powered SQL with ChatGPT)

> [!info] 📎 Official Reference
> [ChatGPT Help — OpenAI](https://help.openai.com/en/articles/6783457-chatgpt-faq)

> [!note] 🎬 What Jed Shows — Sections 45–46 (AI & ChatGPT)
> **Section 45 (intro):** Jed opens ChatGPT in a browser — the clean two-panel layout (conversation above, prompt bar below). He types a complex financial question then says *"watch what happens when I add my context"* — he prepends *"I'm a beginner, explain each step"* and the response transforms completely. Key demo: asking ChatGPT to assess a house purchase — it builds a financial model mid-conversation, showing how general-purpose the tool is beyond just SQL.
>
> **Section 46 (SQL with AI):** Jed uploads a CSV to ChatGPT Plus and pastes 6 query requirements in a single message — ChatGPT returns all 6 queries formatted and explained. He then pastes a SQL error message → *"I got this error, what's wrong?"* → ChatGPT diagnoses and rewrites the corrected query. His core workflow: *"never start from scratch — give it your platform, your skill level, and all queries at once — this is how real analysts use it."*

🔗 Related: [[SQL Basics]] · [[Project Management]]

---

## How ChatGPT Works (Simply)
- A **large language model (LLM)** trained on massive amounts of text — it predicts the most likely useful response
- It doesn't "know" things the way humans do — it patterns-matches from training data
- **Free version:** GPT-3.5 — capable but limited context
- **Paid version (Plus):** GPT-4 — much better reasoning, longer context, image generation, Custom GPTs

---

## The 4 Prompting Principles

### 1. Establish Context Immediately (don't iterate from scratch)
❌ Bad: Ask a vague question, then keep refining
✅ Good: Set up context in your **first message** — tell it who you are, what tool you're using, and your skill level

```
"I'm a beginner data analyst using Google BigQuery SQL.
Explain each step as you go. I'm now going to ask you
a series of queries."
```

### 2. State Your Skill Level
- ChatGPT tailors explanations to your level — use it
- "I'm a beginner — explain each line of code"
- "I'm intermediate — skip basics, just explain the logic"

### 3. Outline Needs Before Prompting
- Don't start with one question at a time — **dump all your requirements at once**
- Upload your data structure and paste all your query needs together — saves massive time

### 4. Analyse Your Tone
- ChatGPT picks up on tone — professional prompts get professional responses
- Casual/vague prompts get generic outputs

---

## Using ChatGPT for SQL — Workflow

### Step 1 — Set Up Your Context Script (copy-paste this to start every session)
```
"I'm using [Google BigQuery / SQL Server / MySQL].
I'm a [beginner/intermediate]. Explain each step.
I'm about to upload a dataset and ask you queries."
```

### Step 2 — Upload Your Dataset or Structure
- Paid: Upload actual CSV → ChatGPT reads schema automatically
- Free: Paste the table structure / column names manually

### Step 3 — Ask All Queries at Once
```
"Here are 6 queries I need solved. Give me SQL for each:
1. Find all books priced under $20 published after 2015
2. Top 10 cheapest books
3. Books by J.K. Rowling or in the Fantasy genre
..."
```

### Step 4 — Iterate on a Specific Query
```
"Can you tweak query 3 to also filter by publication year between 2015 and 2017?"
"Explain what the BETWEEN function does — I haven't seen it before"
```

### Step 5 — Debug Errors
- Paste the error message into ChatGPT and say: *"I got this error. What's wrong?"*
- It will diagnose the issue and rewrite the corrected code

---

## Exporting Reports with ChatGPT
- After getting query results, ask ChatGPT to: *"Format this as a summary report with key insights"*
- Can output as markdown, table, or even a PowerPoint structure
- Use a **template prompt** to get consistent formatting every time:
```
"Format this output as an executive summary with:
1 headline finding, 3 bullet insights, and a recommendation"
```

---

## Custom GPTs
- Available on ChatGPT Plus — pre-configured assistants for specific tasks
- Create your own Custom GPT with pre-loaded instructions (e.g. always use BigQuery syntax, always explain line by line)
- Access via: **ChatGPT → Explore GPTs** or create at **chatgpt.com/gpts**

---

## Image Generation (DALL-E / Sora)
- **DALL-E:** Text → image generation (available in ChatGPT Plus)
- **Sora:** Text → video generation (Sora.com — separate product)
- **MidJourney:** Best-in-class image generation — separate subscription (midjourney.com)
- Use case for analysts: generate visuals for presentations and reports

---

## The Canvas Feature
- A **document-style editor** inside ChatGPT — write and edit content collaboratively with AI
- Great for drafting reports, cover letters, and documentation
- Supports live editing — make changes directly in the canvas

---

## Practical Use Cases for Data Analysts

| Task | How to Use ChatGPT |
|---|---|
| Write SQL queries | Paste table schema + requirements → get working code |
| Debug SQL errors | Paste error + code → get fix + explanation |
| Understand a function | "Explain what GROUP BY does in plain English" |
| Generate reports | Paste query results → ask for formatted summary |
| Analyse job ads | Paste job description → "What skills are they really asking for?" |
| Write cover letters | Paste job ad + your background → draft letter |
| Prep for interviews | "Give me 10 behavioural interview questions for a Data Analyst role" |

---

## ⚠️ Common Mistakes

- Starting ChatGPT with no context → generic, vague responses
- Asking one question at a time when you have 10 queries → massive time waste
- Trusting output blindly — always verify SQL logic against your actual data
- Using the free version for complex multi-step problems — upgrade to Plus for serious work
- Uploading sensitive data to ChatGPT — use anonymised/sample data only

---

## 🔗 Related Notes
- [[SQL Basics]] — The core SQL concepts to understand before using AI to write them
- [[Project Management]] — Using AI tools in a professional analyst workflow
