# Patterns

Common development patterns for Vibecoding.

---

## Graph-First Pattern

Always query the knowledge graph before editing.

```
1. graphify update .
2. graphify query "which files handle X?"
3. Read relevant files
4. Make changes
5. Log to MEMORY.md
```

---

## God Node Exploration

Start from most-connected files:

```bash
# Find god nodes (top 10)
graphify query "what are the most connected files?" --budget 200

# Or Python:
python3 -c "
import json
from collections import Counter
g = json.load(open('graphify-out/graph.json'))
deg = Counter()
for e in g['links']:
    deg[e['source']] += 1; deg[e['target']] += 1
for node_id, count in deg.most_common(10):
    node = next(n for n in g['nodes'] if n['id'] == node_id)
    print(f'{count:3d} {node[\"path\"]}')
"
```

Then explore from that file's edges.

---

## Decision Log Pattern

Every decision → MEMORY.md entry:

```markdown
### 2026-04-25 23:00

**Task**: Add JWT authentication

**Changes**:
- `api/auth.py` - JWT handler
- `docs/auth.md` - API docs

**Reason**: Needed for user sessions

**Graph impact**: 79→85 nodes (+6), 72→80 edges (+8)

**Agent**: Claude Sonnet 4

**Human**: Approved
```

---

## Review Workflow

```
Write test → Run (fails) → AI implements → Run (passes) → Refactor
```

Agents generate passing implementations, humans verify correctness.

---

## Incremental Graph Updates

Skip graph rebuild for minor edits (log in MEMORY.md):

```markdown
**Graph impact**: None (doc-only change)
**Graph rebuild**: Skipped
```

Rebuild when:
- Files added/removed/renamed
- Imports change
- Directory structure changes

---

## Feature Branching

```bash
git checkout -b feat/description
# Work with AI agent
git commit -m "feat: short description"
git push origin feat/description
# Create PR, human reviews, merge to main
```

---

## Memory Chaining

Link related decisions:

```markdown
**Related**: 2026-04-25 10:00 (previous decision)
```

Creates traceability across time.

---

## Ask-First Pattern

When uncertain, log question first:

```markdown
### {timestamp}

**Task**: Question - refactor auth module?

**Options**:
1. Keep current (working but messy)
2. Refactor (clean but risky)

**Reason**: Unsure about risk tolerance

**Agent**: {model}
**Human**: Guidance requested
```

---

## Graph Diff

Compare before/after:

```python
before = json.load(open("graph-before.json"))
after = json.load(open("graph-after.json"))
# Compute diff of nodes/edges
```

Useful for PR impact analysis.

---

## See Also

- `WORKFLOWS.md` - Step-by-step procedures
- `docs/API.md` - Graph API reference
