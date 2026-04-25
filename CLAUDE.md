# Claude Code Configuration

---

## System

Knowledge graph-driven documentation. Build graph before scanning.

---

## Knowledge Graph

```
Nodes: 79
Edges: 72
Key: claude_agnostic_setup_proxy_go_main_go, app2, supabase
```

---

## Commands

```bash
# Build/update knowledge graph
graphify update .

# Query
graphify query "your question"

# Explain
graphify explain "path/to/file"
```

---

## Files

- `AGENTS.md` - Agent instructions (loaded automatically)
- `.memory/MEMORY.md` - Decision log
- `docs/` - Technical reference
