# Workflows

Common procedures for Vibecoding development.

---

## Standard Workflow

For any task (feature, bug, refactor):

1. Human describes task
2. Agent builds knowledge graph: `graphify update .`
3. Agent queries graph for relevant files
4. Agent makes changes
5. Agent logs decision to `.memory/MEMORY.md`
6. Human reviews and approves
7. Human commits

---

## Feature Development

```
1. Branch: git checkout -b feat/short-name
2. Graph: graphify update .
3. Query: graphify query "which files handle X?"
4. Implement: Agent edits code
5. Document: Agent updates relevant .md files
6. Log: Agent appends to MEMORY.md
7. Review: Human checks changes
8. Commit: git commit -m "feat: description"
```

---

## Bug Fix

```
1. Describe bug symptoms
2. Graph: graphify update .
3. Query: graphify query "where could Y cause issues?"
4. Diagnose: Agent finds root cause
5. Fix: Agent patches code
6. Test: Verify fix works
7. Log: Document bug + fix in MEMORY.md
8. Commit
```

---

## Graph Updates

Run after structural changes:

```bash
graphify update .
```

Triggers:
- Files added/removed/renamed
- Directory changes
- New file types

Not needed for:
- Pure content edits
- Documentation-only changes

---

## Memory Management

### Append Only

Never delete or edit existing MEMORY.md entries.

### Log Every Decision

```markdown
### 2026-04-25 20:45

**Task**: Add JWT authentication

**Changes**:
- `api/auth.py` - JWT handler
- `docs/auth.md` - Documentation

**Reason**: Required for user sessions

**Graph**: 79→84 nodes (+5), 72→78 edges (+6)

**Agent**: Claude Sonnet 4

**Human**: Approved
```

---

## MCP-Enhanced Workflows

### Generate UI Component with Magic MCP

```
Task: "Add pricing table component"

1. graphify update .
2. Agent: /magic component PricingTable with 3 tiers
3. Magic MCP returns: components/ui/pricing-table.tsx
4. Agent places in correct location
5. Agent imports and uses in page
6. Log: **MCP**: magic
```

### Build Database with Supabase MCP

```
Task: "Create subscription tables"

1. graphify query "where are other tables defined?"
2. Agent: Uses Supabase MCP to create migration
3. MCP generates SQL + updates schema
4. Agent creates TypeScript types
5. Agent writes service layer
6. Log: **MCP**: supabase
```

### Add Payment with Stripe MCP

```
Task: "Add subscription billing"

1. Agent: /stripe create product "Pro Plan" $29/mo
2. Stripe MCP creates product + price in dashboard
3. Agent implements checkout API route
4. Agent creates pricing page
5. Agent adds webhook handler for success/failure
6. Log: **MCP**: stripe, magic
```

### E2E Test with Playwright MCP

```
Task: "Test user can purchase subscription"

1. Agent: Uses Playwright MCP
2. MCP generates: tests/e2e/checkout.spec.ts
3. Test covers: visit → sign-in → select plan → checkout
4. Agent runs test locally
5. Log: **MCP**: playwright
```

### GitHub PR with GitHub MCP

```
Task: "Create PR for feature"

1. Agent: Uses GitHub MCP
2. MCP creates PR with:
   - Title from commit message
   - Body from MEMORY entry
   - Labels from task type
3. MCP adds reviewers
4. Log: **MCP**: github
```

---

## Common Commands

```bash
graphify update .          # Update knowledge graph
graphify query "?"        # Ask about codebase
graphify path A B         # Find path between files
graphify explain FILE     # Explain a file's role

cat .memory/MEMORY.md     # Read recent decisions
tail -20 .memory/MEMORY.md
```

---

## Git Workflow

```
main
  └── topic-branch (agent work)
       └── commit (human review)
            └── merge to main
```

Agents commit to branches, humans merge to main.
