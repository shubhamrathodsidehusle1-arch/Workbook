# Documentation

Technical reference for Vibecoding development.

---

## Overview

This directory contains detailed technical documentation for building full-stack applications with Vibecoding, MCP tools, and great UI.

---

## Documents

| File | Purpose |
|------|---------|
| `API.md` | Graphify CLI & Python API reference |
| `MCP.md` | Model Context Protocol servers & usage |
| `UI.md` | Frontend UI guidelines (shadcn/ui, Tailwind) |
| `FULLSTACK.md` | Full-stack architecture patterns |
| `PATTERNS.md` | Common development patterns |
| `SECURITY.md` | Security guidelines |

---

## Getting Started

New to Vibecoding? Read in order:

1. `../README.md` - Project overview
2. `../VIBECODING.md` - Philosophy & principles
3. `../WORKFLOWS.md` - Standard workflows
4. `ENVIRONMENT.md` - Setup instructions
5. `docs/API.md` - Learn graphify commands
6. `docs/MCP.md` - Understand MCP tools
7. `docs/UI.md` - Build great UIs
8. `docs/FULLSTACK.md` - Full-stack patterns

---

## Quick Reference

### Building UI

```
1. graphify update .
2. /magic component Card with header and footer
3. Component appears in components/ui/card.tsx
4. Agent composes into page
5. Log to MEMORY.md
```

See `docs/UI.md` for component architecture.

### Full-Stack Feature

```
1. graphify query "where is the API layer?"
2. Create DB table via Supabase MCP
3. Generate API route
4. Create page with Magic MCP UI
5. Connect frontend to API
6. Test with Playwright MCP
7. Log all steps to MEMORY.md
```

See `docs/FULLSTACK.md` for complete patterns.

### MCP Tool Usage

| Task | MCP to Use |
|------|------------|
| Generate button component | `/magic component Button` |
| Create database table | `supabase` MCP |
| Write E2E test | `playwright` MCP |
| Automate browser | `browser-tools` MCP |
| Manage GitHub PR | `github` MCP |

See `docs/MCP.md` for full MCP list.

---

## Additional Resources

- `AGENTS.md` (root) - AI agent instructions
- `STYLEGUIDE.md` - Code conventions (Python + TypeScript + Tailwind)
- `ARCHITECTURE.md` - System design
- `TESTING.md` - Quality assurance
- `GUARDRAILS.md` - Safety boundaries
- `CONTRIBUTING.md` - How to contribute
- `CHANGELOG.md` - Version history
- `CODE_OF_CONDUCT.md` - Behavioral guidelines

---

**Note:** All documentation follows standard format with horizontal rules (`---`) between sections. No placeholders (TODO, FIXME).
