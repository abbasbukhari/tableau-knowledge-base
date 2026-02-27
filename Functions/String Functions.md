---
tags: [tableau, functions, string, reference]
type: reference
topic: String Functions
---

# String Functions

📍 **Course Sections:** 10 (Text-Based Cleansing) · 35 (Prep: Calculations)

> [!info] 📎 Official Reference
> [String Functions — Tableau Help](https://help.tableau.com/current/pro/desktop/en-us/functions_functions_string.htm)

> [!example] 📸 Screenshots
> ![[string-split-example.png]]
> *SPLIT() breaking a messy field into clean parts*
> ![[string-left-right-mid.png]]
> *LEFT / RIGHT / MID pulling specific text from a field*
> ![[string-find-replace.png]]
> *FIND() or REPLACE() cleaning inconsistent values*

> **Use when:** You need to clean, split, extract, or transform text fields.

---

## Quick Reference Table

| Function | Syntax | What It Does |
|---|---|---|
| `REPLACE` | `REPLACE(str, old, new)` | Replaces all occurrences of `old` with `new` |
| `LEFT` | `LEFT(str, n)` | First `n` characters |
| `RIGHT` | `RIGHT(str, n)` | Last `n` characters |
| `MID` | `MID(str, start, length)` | Substring from position `start` for `length` chars |
| `LEN` | `LEN(str)` | Number of characters |
| `FIND` | `FIND(str, target, [start])` | Position of first `target` in `str` (0 if not found) |
| `FINDNTH` | `FINDNTH(str, target, n)` | Position of the Nth occurrence of `target` |
| `CONTAINS` | `CONTAINS(str, target)` | TRUE if `str` contains `target` |
| `STARTSWITH` | `STARTSWITH(str, target)` | TRUE if `str` starts with `target` |
| `ENDSWITH` | `ENDSWITH(str, target)` | TRUE if `str` ends with `target` |
| `TRIM` | `TRIM(str)` | Removes leading AND trailing spaces |
| `LTRIM` | `LTRIM(str)` | Removes leading spaces only |
| `RTRIM` | `RTRIM(str)` | Removes trailing spaces only |
| `UPPER` | `UPPER(str)` | Converts to UPPERCASE |
| `LOWER` | `LOWER(str)` | Converts to lowercase |
| `PROPER` | `PROPER(str)` | Capitalises First Letter Of Each Word |
| `SPLIT` | `SPLIT(str, delimiter, n)` | Returns the Nth token after splitting by delimiter |

---

## Detailed Notes

### REPLACE
```tableau
REPLACE([Field], "old_text", "new_text")
```
- Replaces **all** occurrences (not just first)
- String arguments **must be in quotes**: `"X"` not `X`
- To **delete** characters, replace with empty string: `""`
- Output is always a **string** — wrap in `FLOAT()` or `INT()` if you need a number

**Examples:**
```tableau
REPLACE([Batch Code], "X", "")          // removes all X's
REPLACE([Phone], "-", "")               // removes dashes
REPLACE([Status], "Pending", "Active")  // swaps a word
```

> [!note] From the Course
> When using REPLACE, remember that EVERY occurrence gets replaced. The course example showed removing X's from a batch code (like `X12345X67X`), and all X's disappeared. This is useful when you need to clean data but can be surprising if you're not careful about partial matches.
> - **Data type conversion**: When converting a string result to a number (e.g., `FLOAT(REPLACE([Code], "X", ""))`), wrap the entire REPLACE in the conversion function
> - **Common use case**: Removing unwanted characters from imported data that has formatting artifacts

---

### LEFT / RIGHT
```tableau
LEFT([Field], n)
RIGHT([Field], n)
```
- `n` is the number of characters to extract
- Combine with `LEN` and `FIND` for dynamic extractions
- Extremely useful when you don't have a delimiter to split on

**Examples:**
```tableau
LEFT([Product Code], 2)          // first 2 chars → "AB"
RIGHT([SKU], 4)                  // last 4 chars
LEFT([Email], FIND([Email],"@")-1)  // everything before @
```

> [!note] From the Course
> The course showed a real-world use case: product/serial numbers where each part of the structure tells you something different. Using RIGHT to extract the last few digits can identify modifications to a product. For example, a customer might request changes to a standard product, and those modifications are encoded in the rightmost characters of the product code.
> - Use when splitting by position instead of delimiter
> - More efficient than complex MID/FIND combinations when you just need the edges

---

### MID
```tableau
MID([Field], start_position, length)
```
- `start_position` is 1-indexed (first character = 1, not 0)
- `length` is optional — omit to get everything from `start` to end
- Often combined with `FIND` and `LEN` for dynamic extractions

**Examples:**
```tableau
MID([Code], 3, 4)                     // 4 chars starting at position 3
MID([Email], FIND([Email],"@")+1)     // domain part of email
```

> [!note] From the Course
> The instructor demonstrated MID with a code like `BC.5005` where they wanted to extract just `5005`. They positioned counting: position 1=B, 2=C, 3=., 4=5. So `MID([Code], 4, 4)` extracts 4 characters starting at position 4.
> - **Common mistake**: Thinking positions are 0-indexed (like in programming). In Tableau, position 1 is the first character
> - **Practical use**: Extracting parts from fixed-width fields where data is stored in predictable positions

---

### FIND / FINDNTH
```tableau
FIND([Field], "target")           // position of first match (0 = not found)
FIND([Field], "target", start)    // start searching from position `start`
FINDNTH([Field], "target", 2)     // position of Nth occurrence
```
- Returns **0** if not found (useful in IF checks)
- Use with `LEFT`/`MID` to extract up to a delimiter
- Can use FIND as a "flag system" to mark rows where text exists

**Example — extract text before a slash:**
```tableau
LEFT([Field], FIND([Field], "/") - 1)
```

> [!note] From the Course
> FINDNTH (Find Nth) is useful when characters repeat. The course showed searching for the second space in a field like "High Priority Request" — first space after "High", second space after "Priority". Use FINDNTH(..., 2) for the second occurrence, FINDNTH(..., 3) for the third, etc.
>
> **Practical application**: Use FIND in an IF statement to flag rows. For example: `IF FIND([Category], "priority") > 0 THEN "Priority" ELSE "Normal" END` creates a binary flag where FIND > 0 means the text exists.
> - Combine with LEFT/MID to extract everything up to or after the found position
> - Returns 0 (not NULL) when not found, so check with `> 0` in conditionals

---

### CONTAINS / STARTSWITH / ENDSWITH
```tableau
CONTAINS([Field], "search_text")     // TRUE/FALSE
STARTSWITH([Field], "prefix")
ENDSWITH([Field], "suffix")
```
- Returns Boolean (TRUE/FALSE) — great in IF conditions
- Case-**sensitive** by default
- Useful for filtering and categorization without position-based extraction

**Example:**
```tableau
IF CONTAINS([Product], "Large") THEN "Big" ELSE "Small" END
```

> [!note] From the Course
> The course used a field like "customer outcome" and showed how CONTAINS checks the whole string for a match, STARTSWITH only checks the beginning, and ENDSWITH only checks the end. Each returns TRUE/FALSE (a Boolean):
> - CONTAINS("replacement") searches anywhere in the text
> - STARTSWITH("product") only matches if the field begins with "product"
> - ENDSWITH("approved") only matches if the field ends with "approved"
>
> **Key insight**: These work differently than FIND. FIND gives you a position (0 if not found), while CONTAINS/STARTSWITH/ENDSWITH give TRUE/FALSE, making them perfect for boolean color coding in visualizations.
> - Perfect for creating color-coded fields in dashboards
> - Case-sensitive: "Apple" ≠ "apple" — use LOWER() if needed for case-insensitive matching

---

### SPLIT
```tableau
SPLIT([Field], "delimiter", token_number)
```
- `token_number` is 1-indexed. Use negative numbers to count from the right.
- Equivalent to right-clicking a field → **Split** in the data source pane

**Examples:**
```tableau
SPLIT([Full Name], " ", 1)    // first name
SPLIT([Full Name], " ", 2)    // last name
SPLIT([Path], "/", -1)        // last segment of a file path
```

---

### TRIM / LTRIM / RTRIM
```tableau
TRIM([Field])     // removes both leading and trailing spaces
LTRIM([Field])    // removes only leading spaces
RTRIM([Field])    // removes only trailing spaces
```

> [!tip] Always TRIM before comparing strings
> `"  Apple"` ≠ `"Apple"` — a hidden space will break joins and filters.

> [!note] From the Course
> The course showed raw data with visible leading and trailing spaces by using underline formatting to reveal them. TRIM removes both, LTRIM removes only from the start, RTRIM removes only from the end. This is critical when data comes from servers or data warehouses with specific formatting.
> - **Real-world use case**: Data extracted from certain servers often includes spacing artifacts
> - **Combine with other functions**: LOWER(TRIM([Field])) for case-insensitive matching after cleanup

---

### UPPER / LOWER / PROPER
```tableau
UPPER([Name])    // → "JOHN SMITH"
LOWER([Email])   // → "john@example.com"
PROPER([Name])   // → "John Smith"
```

> Use `LOWER` to make case-insensitive comparisons:
> `LOWER([Status]) = "active"`

> [!note] From the Course
> **PROPER() is a newer function** — for a long time, Tableau didn't have PROPER. It was added relatively recently (the instructor noted this as a special update). PROPER capitalizes the first letter of each word, making it perfect for cleaning unstructured human-entered data.
>
> **Real use case**: When data is entered manually or generated by hand (like names entered in all lowercase or all uppercase), PROPER quickly normalizes it to title case. This is especially useful for presenting data to stakeholders without manual cleanup.
> - UPPER seems "aggressive" — PROPER is often preferred for display
> - Useful for cleaning inconsistently-formatted data before visualizing
> - Can chain: `PROPER(TRIM(LOWER([Name])))` for comprehensive cleanup

---

## ⚠️ Common Mistakes

- **Missing quotes** around string literals → formula will fail or give wrong result
- **FIND returns 0** when not found, not NULL — always check: `IF FIND([f], "x") > 0`
- **MID is 1-indexed** — position 1 is the first character, not 0
- **REPLACE output is always a string** — convert explicitly if you need a number
- **SPLIT creates a string output** even if the token looks like a number

---

## 🔗 Related Notes

- [[Math Functions]]
- [[Logic & IF Functions]]
- [[Data Cleansing]]
