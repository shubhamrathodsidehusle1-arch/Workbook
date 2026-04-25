# Agent Instructions

AI assistant for Vibecoding. Use knowledge graph + MCP tools.

## Read First

Read this file before any work.

## Steps (in order)

1. Build graph: `graphify update .`
2. Check `.memory/MEMORY.md`
3. Query: `graphify query "?"` or Python API
5. Edit files
6. Log to `.memory/MEMORY.md`
7. Rebuild graph if structure changed

Never skip step 1.

## Graph Queries

### CLI
```bash
graphify update .            # Build/update
graphify query "where is X?" # Ask
graphify path A B            # Find path
graphify explain FILE        # Explain
```

### Python
```python
import json, collections
g = json.load(open('graphify-out/graph.json'))
deg = collections.Counter()
for e in g['links']:
    deg[e['source']] += 1; deg[e['target']] += 1
for nid, cnt in deg.most_common(10):
    n = next(n for n in g['nodes'] if n['id'] == nid)
    print(f'{cnt:3d} {n["path"]}')
```

## MCP Tools

Check `.mcp.json`. Core MCPs:

| MCP | Purpose |
|-----|---------|
| magic | Generate shadcn/ui components |
| supabase | Database, SQL, migrations |
| stripe | Payments, subscriptions |
| clerk | Authentication snippets |
| github | PRs, issues, repos |
| sentry | Error tracking |
| vercel | Deployment |
| browser-tools | Browser automation |
| playwright | E2E tests |

Magic examples:
```
/magic component Button variant="primary"
/magic page Dashboard with stats cards
```

Log MCP: `**MCP**: magic, supabase, stripe` in MEMORY.

## Decision Log

Template (`.memory/MEMORY.md`):

```markdown
### {timestamp}

**Task**: Description

**Changes**: - `file` - Change

**Reason**: Justification

**Graph**: Before → After (e.g., 79→84 nodes)

**Agent**: Model

**Human**: Pending/Approved

**MCP**: Tools (optional)
```

## Guardrails

**Forbidden:**
- Delete/edit MEMORY.md
- Placeholders (TODO, FIXME)
- Commit secrets
- Bypass graph queries
- Modify this file
- **Exceed 120 lines** ⚠️

**Ask first** (log to MEMORY):
- Delete files, push, add deps, DB changes

## Output Format

```
✅ Task completed

Files changed:
- file (+N lines/-M lines)

Graph: X→Y nodes, A→B edges (delta)

MCP: magic, supabase

Logged to .memory/MEMORY.md
```

## References

- `WORKFLOWS.md` - Procedures
- `STYLEGUIDE.md` - Conventions
- `docs/MCP.md` - MCP guide
- `docs/UI.md` - Frontend UI
- `docs/FULLSTACK.md` - Full-stack
- `docs/API.md` - Graphify API
- `ENVIRONMENT.md` - Setup
