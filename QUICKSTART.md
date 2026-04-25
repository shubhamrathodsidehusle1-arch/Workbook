# Quick Start - Full-Stack Vibecoding with MCPs

**Status:** ✅ Ready to build full-stack apps with great UI using all MCPs

---

## 30-Second Setup

```bash
# Install graphify
pip install graphify

# Build initial graph
graphify update .

# Configure MCPs (optional but powerful)
cp .mcp.json.example .mcp.json
# Add your API keys (MAGIC_API_KEY, SUPABASE_URL, etc.)

# Start coding!
# Any AI agent will automatically use graph + MCPs
```

---

## What You Get

| Capability | Tool | Documentation |
|------------|------|--------------|
| **Knowledge Graph** | graphify | `docs/API.md` |
| **UI Generation** | Magic MCP (shadcn/ui) | `docs/UI.md` |
| **Database** | Supabase MCP | `docs/FULLSTACK.md` |
| **Full-Stack Patterns** | Next.js + Supabase | `docs/FULLSTACK.md` |
| **Browser Testing** | Playwright MCP | `docs/MCP.md` |
| **GitHub Integration** | GitHub MCP | `docs/MCP.md` |

---

## Example: Build a Dashboard

**Step 1 - Build context:**
```bash
graphify update .
```

**Step 2 - Ask AI:**
```
Human: "Create a dashboard with user stats using Magic MCP"
```

**Step 3 - Agent workflow:**
```
1. Reads AGENTS.md (120-line instruction set)
2. Queries graph for existing patterns
3. Uses Magic MCP: /magic component StatsCards (4 cards)
4. Generates components/ui/stats-card.tsx (shadcn/ui)
5. Uses Supabase MCP to create users table
6. Creates API route: app/api/stats/route.ts
7. Creates page: app/dashboard/page.tsx
8. Logs all steps to .memory/MEMORY.md
9. Outputs: ✅ Task completed + files changed + graph delta
```

Result: **Complete dashboard with live stats in ~10 minutes.**

---

## MCP Cheat Sheet

```
/magic component Button variant="primary" size="lg"
/magic component Card with image, title, actions
/magic component DataTable columns: id, name, email, status
/magic page Dashboard with stats cards and recent activity table
/magic pattern auth-sign-in
```

See `docs/MCP.md` for all available MCPs.

---

## Essential Commands

```bash
# Knowledge graph
graphify update .          # Build/update graph
graphify query "where is X?"  # Ask about codebase
graphify explain "FILE"    # Explain file's role

# Development
make graph        # Same as graphify update .
make verify       # Graph + lint + test
make help         # All Make targets

# Memory
cat .memory/MEMORY.md      # Decision log
tail -20 .memory/MEMORY.md  # Recent decisions

# Graph inspection
ls graphify-out/
cat graphify-out/graph.json | python3 -m json.tool | head -50
```

---

## Key Files (Know These)

```
AGENTS.md          ← Read first (120 line limit)
WORKFLOWS.md       ← How to do things
STYLEGUIDE.md      ← Code + UI conventions
GUARDRAILS.md      ← Safety rules
docs/
  ├── MCP.md       ← MCP tools reference
  ├── UI.md        ← shadcn/ui + Tailwind
  ├── FULLSTACK.md ← Next.js + Supabase patterns
  └── API.md       ← Graphify API
.memory/MEMORY.md  ← Decision log (append-only)
```

---

## Before Starting Any Task

**Agent checklist:**
- [ ] Read AGENTS.md
- [ ] Build/update graph (`graphify update .`)
- [ ] Check MEMORY.md for recent context
- [ ] Query graph for relevant files
- [ ] Use MCP tools if applicable
- [ ] Make changes
- [ ] Log to MEMORY.md
- [ ] Rebuild graph if structure changed

**Human checklist (before approving):**
- [ ] Code compiles
- [ ] Tests pass (≥80% coverage for new code)
- [ ] Documentation updated
- [ ] MEMORY.md entry present
- [ ] No security issues
- [ ] Follows STYLEGUIDE.md

---

## Common Tasks

### Add a new page

```
/magic page UserProfile with avatar and edit form
→ generates page.tsx + form components
→ agent wires up API route
→ tests added
```

### Create API endpoint

```
Agent creates: app/api/users/route.ts
- GET: list users
- POST: create user
- PATCH: update user
- DELETE: delete user
Each with Zod validation + error handling
```

### Add database table

```
Supabase MCP generates:
- SQL migration
- Drizzle schema
- TypeScript types
- CRUD service
```

### Write tests

```
Using Playwright MCP for E2E:
/magic test "user can sign in and access dashboard"
→ generates tests/e2e/sign-in.spec.ts
```

---

## Guardrails Reminder

**Can do:**
- Read files, query graph, write .md
- Use enabled MCPs (from .mcp.json)
- Append to MEMORY.md
- Run graphify

**Ask first (log to MEMORY):**
- Delete files
- Push to remote
- Add dependencies
- Change DB schema
- **Add/remove MCP servers**

**Forbidden:**
- Delete MEMORY entries
- Add TODO/FIXME
- Commit secrets
- Bypass graph
- Modify AGENTS.md
- Exceed 120-line AGENTS.md limit

---

## Troubleshooting

**Graph not building:**
```bash
graphify update .  # Check error
pip install --upgrade graphify
```

**MCP not responding:**
```bash
# Verify API keys
echo $MAGIC_API_KEY
echo $SUPABASE_URL

# Check .mcp.json syntax
python3 -m json.tool .mcp.json
```

**Import errors from Magic:**
Magic uses `@/components/ui/...`. Ensure `tsconfig.json` has:
```json
{
  "compilerOptions": {
    "baseUrl": ".",
    "paths": {
      "@/*": ["./*"]
    }
  }
}
```

---

## What's Special About This Setup

1. **Agent-agnostic** - Works with Claude, GPT, local models
2. **Graph-first** - Never code without knowledge graph
3. **MCP-powered** - UI generation, DB, browser, GitHub
4. **Memory-driven** - All decisions logged forever
5. **Standard format** - All docs follow conventions
6. **Quality gates** - Pre-commit hooks, linting, testing
7. **Full-stack ready** - Frontend + Backend + Database
8. **Great UI by default** - Magic MCP + shadcn/ui

---

## Learn More

- **Philosophy**: `VIBECODING.md`
- **Workflows**: `WORKFLOWS.md`
- **UI Details**: `docs/UI.md`
- **Full-Stack**: `docs/FULLSTACK.md`
- **All MCPs**: `docs/MCP.md`
- **Graph API**: `docs/API.md`

---

**You're ready to build full-stack apps with AI at unprecedented speed.**

Start with: `graphify update .` then invoke your AI agent.
