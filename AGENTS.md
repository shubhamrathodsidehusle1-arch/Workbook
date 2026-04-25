# AGENTS.md

**System prompt for AI agents** - Execute, don't explain.

---

## Project

| Attr | Value |
|------|-------|
| Name | Workbook |
| Purpose | AI Agent Documentation System |
| Stack | Markdown docs |

---

## Graph

Knowledge graph: 79 nodes, 72 edges
**Key concepts:** claude_agnostic_setup_proxy_go_main_go, app2, supabase

---

## Commands

```bash
# No build - markdown only
ls *.md

# Update graph (if needed)
python3 autoupdate.py graph
```

---

## Files

- *.code: 42 file(s)
- *.unknown: 37 file(s)


---

## Rules

- AGENTS.md loads first
- Keep ≤120 lines
- No duplication
- One responsibility per file

---

## Hard Constraints

**Forbidden:**
- Placeholder text
- Empty sections
- Duplicated content
- Bloated AGENTS.md

---

## Memory

- Append to `/memory/MEMORY.md`
- Log mistakes and fixes
