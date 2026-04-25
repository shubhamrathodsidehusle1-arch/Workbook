# Vibecoding Setup Summary

Default root folder structure for agent-agnostic AI development.

---

## What is this?

A complete, production-ready Vibecoding setup that works with **any AI assistant** (Claude, GPT, local models, etc.). Uses `graphify` directly - no wrapper scripts.

---

## Files Structure

```
Workbook/
├── AGENTS.md              # AI agent instructions (read first)
├── WORKFLOWS.md           # Development workflows
├── ENVIRONMENT.md         # Setup & dependencies
├── ARCHITECTURE.md        # System design
├── STYLEGUIDE.md          # Code conventions
├── GUARDRAILS.md          # Safety boundaries
├── TESTING.md             # QA strategy
├── CONTRIBUTING.md        # Contribution guide
├── CHANGELOG.md           # Version history
├── CODE_OF_CONDUCT.md     # Behavioral guidelines
├── VIBECODING.md          # Philosophy & principles
├── README.md              # Project overview
├── CLAUDE.md              # Claude-specific hints (optional)
├── LICENSE                # MIT License
├── Makefile               # Convenient commands
├── .editorconfig          # Editor consistency
├── .pre-commit-config.yaml # Quality checks
├── .markdownlint.yaml     # Markdown lint rules
├── .gitignore            # Git exclusions
├── .memory/
│   └── MEMORY.md         # Decision log (append-only)
├── docs/
│   ├── README.md         # Docs index
│   ├── API.md            # graphify API reference
│   ├── PATTERNS.md       # Common patterns
│   └── SECURITY.md       # Security guidelines
├── graphify-out/         # Generated knowledge graph (gitignored)
└── workspace/            # Active development files
```

---

## Key Features

### Agent-Agnostic
- No specific AI vendor required
- Works with any CLI-compatible agent
- AGENTS.md is vendor-neutral

### Graphify-Based
- Uses `graphify` CLI directly (no wrapper)
- Commands: `graphify update .`, `graphify query "?"`, etc.
- Knowledge graph stored in `graphify-out/graph.json`

### Standard Format
- All .md files use ATX headings (# Title)
- Horizontal rules (---) between sections
- No placeholders (TODO, FIXME)
- Consistent terminology

### Quality Enabled
- Pre-commit hooks (lint, format, type check)
- EditorConfig for consistent editing
- Markdown lint configuration
- Makefile for common tasks

---

## Quick Start

```bash
# 1. Install graphify
pip install graphify

# 2. Build knowledge graph
make graph
# or
graphify update .

# 3. Start coding
# Any AI agent will read AGENTS.md automatically
```

---

## Common Commands

```bash
# Using Make
make graph        # Build knowledge graph
make query        # Ask graph question
make test         # Run tests
make verify       # Run all checks
make help         # Show all targets

# Using graphify directly
graphify update .          # Build/update graph
graphify query "question"  # Ask about codebase
graphify explain "file"    # Explain a file
graphify path A B          # Find path between files
```

---

## Document Types

**Root-level docs** (core system):
- `AGENTS.md` - Agent instructions (120 line limit)
- `WORKFLOWS.md` - How to do things
- `ENVIRONMENT.md` - Setup
- `ARCHITECTURE.md` - Design
- `STYLEGUIDE.md` - Conventions
- `GUARDRAILS.md` - Safety
- `TESTING.md` - QA
- `CONTRIBUTING.md` - How to contribute
- `VIBECODING.md` - Philosophy

**Reference docs** (in `docs/`):
- `API.md` - Technical API reference
- `PATTERNS.md` - Common patterns
- `SECURITY.md` - Security guidelines

**Logs** (in `.memory/`):
- `MEMORY.md` - Append-only decision log

---

## Terminology

| Term | Meaning |
|------|---------|
| `graphify` | CLI tool that builds knowledge graph |
| `knowledge graph` | The graph data (nodes + edges) |
| `AGENTS.md` | Instructions all agents must read |
| `MEMORY.md` | Immutable decision history |
| `god nodes` | Most-connected files (core modules) |

---

## Workflow

```
1. Human: "Implement feature X"
2. Agent: Reads AGENTS.md
3. Agent: Runs graphify update .
4. Agent: Queries graph for context
5. Agent: Makes changes
6. Agent: Logs to .memory/MEMORY.md
7. Human: Reviews & approves
8. Human: Commits
```

---

## Standards

- **Code**: 4-space indent, 100 char lines, type hints required
- **Markdown**: ATX headings, --- separators, no placeholders
- **Commits**: Conventional Commits (feat, fix, docs, etc.)
- **Graph**: Always current before making changes
- **Memory**: Append-only, never delete

---

## Guardrails

**Allowed:** Read files, query graph, write .md, append to MEMORY.md

**Ask first:** Delete files, modify AGENTS.md, push to remote, add dependencies

**Forbidden:** Delete MEMORY entries, add placeholders, commit secrets, bypass graph

---

## Support

- Read `docs/API.md` for graphify usage
- Check `WORKFLOWS.md` for common patterns
- See `VIBECODING.md` for philosophy
- Review `ARCHITECTURE.md` for system design

---

**Status:** ✅ Production-ready default Vibecoding template
**Version:** 1.0.0
**License:** MIT
