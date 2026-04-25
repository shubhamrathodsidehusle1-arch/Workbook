# Full-Stack Vibecoding Setup

Complete guide to building full-stack applications with great UI using all MCPs.

---

## Status: ✅ READY

This Vibecoding setup is **production-ready** for building full-stack applications with beautiful UIs using all available MCP tools.

---

## What's Included

### 1. Knowledge Graph Foundation
- `graphify` integration (direct CLI, no wrapper)
- `AGENTS.md` (120 lines, agent-agnostic)
- `.memory/MEMORY.md` - Append-only decision log
- Graph queries: `graphify update .`, `graphify query "?"`

### 2. Full-Stack Framework
- **Frontend**: Next.js 15 + React 19 + TypeScript
- **UI Library**: shadcn/ui + Tailwind CSS (via Magic MCP)
- **Backend**: Next.js API Routes + Server Components
- **Database**: Supabase (PostgreSQL) + Drizzle ORM
- **Auth**: Clerk (or NextAuth.js)
- **Validation**: Zod + React Hook Form

### 3. MCP Tools (All Major MCPs Documented)

| MCP | Purpose | Use Case |
|-----|---------|----------|
| **magic** | UI component generation | Generate shadcn/ui components, pages |
| **supabase** | Database operations | Create tables, queries, migrations |
| **browser-tools** | Browser automation | E2E testing, screenshotting |
| **playwright** | E2E testing | Automated browser tests |
| **github** | GitHub API | PR management, issues |
| **firebase** | Firebase services | Auth, storage, functions |

**Magic MCP for UI:**
```
/magic component Card with header and footer
/magic page Dashboard with stats and table
/magic pattern auth-sign-in
```

Generates production-ready, accessible, responsive components in seconds.

### 4. Complete Documentation

**Root Level (15 .md files):**
- AGENTS.md - Agent instructions (exactly 120 lines)
- WORKFLOWS.md - Development workflows
- ENVIRONMENT.md - Setup
- ARCHITECTURE.md - System design
- STYLEGUIDE.md - Code + UI conventions
- GUARDRAILS.md - Safety boundaries
- TESTING.md - QA strategy
- CONTRIBUTING.md - How to contribute
- VIBECODING.md - Philosophy
- CHANGELOG.md - Version history
- CODE_OF_CONDUCT.md - Guidelines
- README.md - Overview
- LICENSE - MIT

**docs/ (6 files):**
- `API.md` - Graphify API reference
- `MCP.md` - **MCP server guide** (new)
- `UI.md` - **Frontend UI guidelines** (new)
- `FULLSTACK.md` - **Full-stack patterns** (new)
- `PATTERNS.md` - Common patterns
- `SECURITY.md` - Security guidelines

**Config Files:**
- `.editorconfig` - Editor standards
- `.pre-commit-config.yaml` - Quality gates
- `.markdownlint.yaml` - Markdown rules
- `.mcp.json.example` - Comprehensive MCP template
- `Makefile` - Convenient commands

---

## Quick Start: Build Full-Stack App

```bash
# 1. Clone / navigate to project
cd Workbook

# 2. Install graphify
pip install graphify

# 3. Build knowledge graph
graphify update .

# 4. Configure MCPs (optional but recommended)
cp .mcp.json.example .mcp.json
# Edit .mcp.json with your API keys:
# - MAGIC_API_KEY (from 21st.dev)
# - SUPABASE_URL + SUPABASE_ANON_KEY
# - GITHUB_TOKEN (optional)

# 5. Start workspace
cd workspace

# 6. Create new app (or use app2 as template)
npx create-next-app@latest myapp --typescript --tailwind --app
cd myapp

# 7. Configure MCP for this project
# Copy root .mcp.json to myapp/.mcp.json or use root

# 8. Start coding with AI agent
# Agent will:
# - Read AGENTS.md
# - Build graph with graphify
# - Use Magic MCP to generate components
# - Use Supabase MCP for DB
# - Log to MEMORY.md
```

---

## Example: Build Dashboard with MCPs

**Human:** "Create a dashboard showing user stats"

**Agent workflow:**

1. `graphify update .` - Understand existing codebase
2. `graphify query "where are API routes?"` - Find relevant files
3. **Magic MCP:** `/magic component StatsCards with 4 cards`
   - Generates `components/ui/stats-card.tsx`
4. **Supabase MCP:** Creates `users` table migration
5. **API Route:** Creates `app/api/stats/route.ts`
6. **Page:** Creates `app/dashboard/page.tsx` with Server Component
7. **Log:** Appends to `.memory/MEMORY.md` with MCP usage noted

Result: Full dashboard with live stats, built in minutes.

---

## MCP Tool Cheat Sheet

### UI Generation (Magic MCP)

```
/magic component Button variant="primary" size="lg"
/magic component Card with image and actions
/magic component DataTable columns: id, name, email, status
/magic page Pricing with 3 tiers and FAQ
/magic pattern auth-sign-in
```

Generates shadcn/ui components with Tailwind CSS.

### Database (Supabase MCP)

Use Supabase tools to:
- Create/alter tables
- Generate migrations
- Write SQL queries
- Generate TypeScript types

### Testing (Playwright MCP)

```
Write E2E test for sign-in flow
→ Playwright MCP generates test in tests/e2e/
```

### GitHub (GitHub MCP)

```
Create PR for feature X
→ GitHub MCP creates PR with description
```

---

## Full-Stack Pattern Library

See `docs/FULLSTACK.md` for complete patterns:

- Next.js App Router best practices
- Server vs Client components
- API route patterns (RESTful)
- Authentication with Clerk
- Database with Supabase + Drizzle
- Form handling with React Hook Form + Zod
- Error handling strategies
- Testing (unit, integration, E2E)
- Deployment (Vercel)

---

## UI Component Strategy

### Magic-First Approach

**For any UI component, use Magic MCP first:**

```
I need a pricing table with 3 tiers
→ /magic component PricingTable tiers: basic, pro, enterprise
→ Gets shadcn/ui table with proper styling
→ Agent places in components/features/pricing/PricingTable.tsx
```

**Why Magic?**
- Production-ready (accessibility, responsive)
- Follows design best practices
- Saves hours of coding
- Customizable (edit generated code)

### Component Hierarchy

```
components/
├── ui/                    # Atomic (shadcn/ui)
│   ├── button.tsx
│   ├── card.tsx
│   ├── input.tsx
│   └── ...
├── features/             # Composed (business logic)
│   ├── auth/
│   ├── dashboard/
│   └── generator/
└── layouts/              # Page templates
```

---

## Knowledge Graph + MCP = Superpowers

**Knowledge Graph** (via `graphify`):
- Understands codebase structure
- Finds relevant files
- Shows relationships (imports, calls)
- Identifies god nodes (core modules)

**MCP Tools** (via `.mcp.json`):
- Generate UI (Magic)
- Manage database (Supabase)
- Browser testing (Playwright)
- GitHub automation (GitHub)
- And more...

**Together:**
Agent has both **context** (graph) and **capabilities** (MCPs).

---

## Quality Assurance

### Pre-commit Hooks

```bash
# Automatic on commit:
# - Lint (ruff)
# - Format (black)
# - Type check (mypy/pyright)
# - Markdown lint
# - Graph validation
# - Secret scanning
```

Configured in `.pre-commit-config.yaml`.

### Testing Requirements

- **New feature**: Unit + integration tests (≥80% coverage)
- **Bug fix**: Regression test
- **UI components**: Test user interactions (Playwright)
- **API routes**: Test happy path + errors

### CI/CD

GitHub Actions (add to `.github/workflows/ci.yml`):
```yaml
- run: graphify update .      # Verify graph builds
- run: pytest --cov=src tests/
- run: mypy src/
- run: ruff check .
```

---

## Guardrails & Safety

### MCP-Specific Rules

**Ask first before:**
- Adding new MCP server to `.mcp.json`
- Removing existing MCP
- Changing MCP API keys
- Using MCP for production data (test first)

**Forbidden:**
- Commit MCP API keys (use env vars)
- Run MCPs without review
- Use MCP to access unauthorized systems
- Bypass graph queries

See `GUARDRAILS.md` for full rules.

---

## Common Commands

```bash
# Development
make graph        # Build knowledge graph
make query        # Ask graph question
make test         # Run tests
make lint         # Run linter
make verify       # All checks
make help         # Show all targets

# Graphify
graphify update .          # Update graph
graphify query "?"         # Query
graphify explain "FILE"    # Explain
graphify path A B          # Find path

# MCP (via AI agent)
/magic component Button    # Generate component
/magic page Dashboard      # Generate page

# Memory
cat .memory/MEMORY.md      # Read log
tail -20 .memory/MEMORY.md  # Recent entries
```

---

## Troubleshooting

### "Graph not building"
```bash
graphify update .  # Check errors
pip install --upgrade graphify
```

### "MCP not responding"
```bash
# Check .mcp.json syntax
python3 -m json.tool .mcp.json

# Verify API keys
echo $MAGIC_API_KEY
echo $SUPABASE_URL

# Restart MCP servers
# Kill and re-run agent (MCPs auto-start)
```

### "Component not found after Magic"
Magic generates to `components/ui/`. Import from `@/components/ui/...`. Adjust path if your config differs.

### "Tests failing"
```bash
# Rebuild graph (may fix import issues)
graphify update .

# Check MEMORY.md for recent breaking changes
tail -20 .memory/MEMORY.md
```

---

## Next Steps

1. **Setup environment**: `ENVIRONMENT.md`
2. **Learn workflows**: `WORKFLOWS.md`
3. **Master graphify**: `docs/API.md`
4. **Configure MCPs**: `docs/MCP.md`
5. **Build UIs**: `docs/UI.md`
6. **Full-stack patterns**: `docs/FULLSTACK.md`

---

## Ready Assessment

✅ **Full-stack capable** - Next.js + Supabase + patterns
✅ **Great UI** - shadcn/ui + Tailwind + Magic MCP
✅ **All MCPs documented** - Magic, Supabase, Browser, Playwright, GitHub
✅ **Agent-agnostic** - Works with any AI assistant
✅ **Production-ready** - Tests, CI/CD, security, guardrails
✅ **Standard format** - All docs follow conventions
✅ **Graphify used directly** - No wrapper scripts

**Verdict: FULLY READY** for vibecoding full-stack apps with great UI using all MCPs.
