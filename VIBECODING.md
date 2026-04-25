# Vibecoding

Philosophy for AI-native software development.

---

## Definition

**Vibecoding** is an agent-agnostic approach where any AI assistant works with a shared persistent knowledge graph.

---

## Core Concepts

### Knowledge Graph

A directed graph of your codebase built by `graphify`:

- Nodes = files, functions, classes
- Edges = relationships (imports, calls, contains)
- Queryable via CLI or Python API

Build it:
```bash
graphify update .
```

Query it:
```bash
graphify query "where is authentication handled?"
graphify explain "src/api/auth.py"
```

### Graph-First Workflow

Always build knowledge graph before coding:

```
1. graphify update .
2. Query for relevant files
3. Read and understand
4. Make changes
5. Log to MEMORY.md
```

### Memory Log

All decisions appended to `.memory/MEMORY.md`:

```markdown
### 2026-04-25 23:30

**Task**: Description

**Changes**:
- Files modified

**Reason**: Justification

**Graph**: Stats delta

**Agent**: Model name

**Human**: Status
```

Append-only. Never delete.

### Agent Agnostic

Works with any AI:
- Claude Code
- GPT/Cursor
- Local models
- Custom agents

All read `AGENTS.md` and use same knowledge graph.

---

## The Loop

```
Human request
    ↓
Agent reads AGENTS.md
    ↓
Agent builds knowledge graph (graphify update .)
    ↓
Agent queries graph for context
    ↓
Agent makes changes
    ↓
Agent logs to MEMORY.md
    ↓
Human reviews & approves
    ↓
Commit
```

---

## Benefits

- **Context persistence** - Graph remembers
- **Onboarding** - Fast ramp-up
- **Decision history** - Traceability
- **Tool independence** - Switch AI providers freely
- **Auditability** - Full change trail

---

## Files Overview

| File | Purpose |
|------|---------|
| `AGENTS.md` | Agent instructions (read first) |
| `WORKFLOWS.md` | Standard workflows |
| `ENVIRONMENT.md` | Local setup |
| `STYLEGUIDE.md` | Code conventions |
| `GUARDRAILS.md` | Safety boundaries |
| `ARCHITECTURE.md` | System design |
| `MEMORY.md` | Decision log |
| `CHANGELOG.md` | Version history |
| `CONTRIBUTING.md` | How to contribute |
| `CODE_OF_CONDUCT.md` | Behavioral guidelines |
| `docs/` | API, patterns, security |

---

## Getting Started

1. Install graphify: `pip install graphify`
2. Build graph: `graphify update .`
3. Read `AGENTS.md`
4. Start coding with your AI

---

**Next**: Read `WORKFLOWS.md` for common tasks.
