# Vibecoding

AI-native development with persistent knowledge graph.

---

## What

Vibecoding is an **agent-agnostic** system where any AI assistant (Claude, GPT, etc.) builds full-stack applications using:

- **Knowledge graph** (`graphify`) - Understands codebase structure
- **MCP tools** - UI generation, DB operations, browser automation
- **Shared memory** - `.memory/MEMORY.md` tracks all decisions

**Build full-stack apps with great UI in record time.**

---

## Quick Start

```bash
# 1. Install graphify
pip install graphify

# 2. Build knowledge graph
graphify update .

# 3. Configure MCPs (optional, for UI/DB/browser tools)
cp .mcp.json.example .mcp.json
# Edit .mcp.json with your API keys

# 4. Start coding with any AI agent
# Agent reads AGENTS.md automatically and uses graph + MCPs
```

---

## Files

### Core (Root Level)

| File | Purpose |
|------|---------|
| `AGENTS.md` | **Critical** - Read by all AI agents first (≤120 lines) |
| `WORKFLOWS.md` | Development procedures |
| `ENVIRONMENT.md` | Setup & dependencies |
| `STYLEGUIDE.md` | Code conventions (Python + TypeScript + Tailwind) |
| `GUARDRAILS.md` | Safety boundaries |
| `ARCHITECTURE.md` | System design |
| `TESTING.md` | QA strategy |
| `CONTRIBUTING.md` | How to contribute |
| `VIBECODING.md` | Philosophy |
| `CHANGELOG.md` | Version history |
| `CODE_OF_CONDUCT.md` | Guidelines |

### Documentation (`docs/`)

| File | Purpose |
|------|---------|
| `API.md` | Graphify CLI & Python API |
| `MCP.md` | **MCP servers** (UI, DB, browser, GitHub) |
| `UI.md` | **Frontend** - shadcn/ui, Tailwind, components |
| `FULLSTACK.md` | **Full-stack** - Next.js + Supabase + patterns |
| `PATTERNS.md` | Common development patterns |
| `SECURITY.md` | Security best practices |

### Infrastructure

| File/Dir | Purpose |
|----------|---------|
| `.memory/MEMORY.md` | Decision log (append-only) |
| `.mcp.json` | MCP server configuration |
| `graphify-out/` | Generated knowledge graph (gitignored) |
| `workspace/` | Active development projects |

### Tooling

- `.editorconfig` - Editor consistency
- `.pre-commit-config.yaml` - Quality checks
- `.markdownlint.yaml` - Markdown rules
- `Makefile` - Convenient commands
- `LICENSE` - MIT License

---

## Philosophy

See `VIBECODING.md` for core principles.

---

## Capabilities

- Full-stack apps (Next.js + Supabase + Clerk)
- Great UI (shadcn/ui + Tailwind via Magic MCP)
- All MCP tools (UI generation, DB, browser, GitHub)
- Knowledge graph-driven development
- Agent-agnostic (works with any AI)

---

## Example Workflow

```
1. Human: "Build a dashboard with user stats"
2. Agent: Reads AGENTS.md (120-line instruction set)
3. Agent: Runs graphify update . (builds knowledge graph)
4. Agent: Queries graph for existing patterns
5. Agent: Uses /magic component to generate UI
6. Agent: Uses supabase MCP to create DB table
7. Agent: Implements API routes + frontend
8. Agent: Logs to .memory/MEMORY.md
9. Human: Reviews, approves, commits
```

MCP tools provide capabilities; knowledge graph provides context.
