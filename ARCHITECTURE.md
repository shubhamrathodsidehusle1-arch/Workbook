# Architecture

System design of the Vibecoding platform.

---

## Overview

Vibecoding = AI Agents + Knowledge Graph + Shared Memory

```
┌─────────────┐
│ AI Agent    │
│ (any model) │
└──────┬──────┘
       │ reads
┌──────▼──────┐
│ AGENTS.md   │
└──────┬──────┘
       │ queries
┌──────▼──────┐     ┌──────────────┐
│ Knowledge   │────▶│ graphify CLI │
│ Graph       │     │ + Python API │
│ (graph.json)│     └──────────────┘
└──────┬──────┘
       │ informs
┌──────▼──────┐
│ .memory/    │
│ MEMORY.md   │
└─────────────┘
```

---

## Components

### Knowledge Graph

Built by `graphify`, stored in `graphify-out/graph.json`:

- **Nodes**: Files, functions, classes, directories
- **Edges**: Relationships (imports, calls, contains)
- **Properties**: Metadata (type, size, language)

### AGENTS.md

Instructions read by every AI agent:
- Role definition
- Workflow requirements
- Guardrails
- Output format

Max 120 lines (forces conciseness).

### MEMORY.md

Append-only decision log in `.memory/`:

```markdown
### 2026-04-25 20:50

**Task**: Description

**Changes**:
- Files modified

**Reason**: Justification

**Graph**: Stats delta

**Agent**: Model name

**Human**: Status
```

---

## Data Flow

```
Human request
    ↓
Agent reads AGENTS.md
    ↓
Agent runs: graphify update .
    ↓
Graph built (graphify-out/graph.json)
    ↓
Agent queries: graphify query "..."
    ↓
Graph returns relevant nodes/edges
    ↓
Agent makes changes
    ↓
Agent logs to .memory/MEMORY.md
    ↓
Human reviews & commits
```

---

## Graph Statistics

Current project:

```
Nodes: {count}
Edges: {count}
File types: {dict}
God nodes: [most connected files]
```

Auto-updated via `graphify update .`

---

## God Nodes

Most-connected nodes indicate core files:

Example:
```
src/api/main.py      42 edges
src/core/auth.py     38 edges
src/db/models.py     31 edges
```

Agents should explore from god nodes when understanding a system.

---

## Technology

- **graphify** - Knowledge graph builder
- **Markdown** - Documentation format
- **JSON** - Graph data format
- **Python** - Scripting/automation

---

## Extensibility

The design supports:
- Any AI agent (Claude, GPT, local models)
- Any programming language (graphify parses many)
- Large codebases (10k+ files)
- Long-term history (MEMORY.md grows unbounded)

---

## See Also

- `docs/API.md` - graphify API reference
- `docs/PATTERNS.md` - Common workflows
- `ENVIRONMENT.md` - Setup
