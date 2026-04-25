# Contributing

How to contribute to Vibecoding.

---

## Ways to Contribute

- Implement new features
- Fix bugs
- Improve documentation
- Add tests
- Share patterns and workflows
- Report issues

---

## Getting Started

1. Read this document
2. Review `AGENTS.md`
3. Check `MEMORY.md` for recent activity
4. Build graph: `graphify update .`
5. Pick an issue or propose enhancement

---

## Process

### 1. Fork & Branch

```bash
git clone https://github.com/yourusername/Workbook.git
cd Workbook
git checkout -b feat/short-description
```

### 2. Set Up Environment

```bash
pip install graphify
graphify update .
cat ARCHITECTURE.md
```

### 3. Develop

Work with your AI assistant:
- Agent reads `AGENTS.md`
- Agent queries knowledge graph
- Agent makes changes
- Agent logs decisions to `.memory/MEMORY.md`

Human responsibilities:
- Review each AI change
- Ensure tests pass
- Verify docs updated

### 4. Update Documentation

Update relevant files:
- User-facing changes → `WORKFLOWS.md`, `README.md`
- Code conventions → `STYLEGUIDE.md`
- System design → `ARCHITECTURE.md`
- Security → `docs/SECURITY.md`
- New patterns → `docs/PATTERNS.md`

### 5. Test

```bash
graphify update .
mypy src/
pytest tests/
ruff check .
```

### 6. Commit

Conventional Commits required:

```bash
git add .
git commit -m "feat(graph): add caching for faster queries"
```

### 7. Pull Request

```bash
git push origin feat/add-caching
gh pr create --title "feat: add graph caching" \
  --body "Changes:\n- Caches graph queries\n- 50% faster rebuild"
```

---

## Development Rules

### For AI Agents
- Always read `AGENTS.md` first
- Build graph before modifications
- Log every decision to MEMORY.md
- No placeholders
- Respect file line limits

### For Humans
- Review all AI-generated changes
- Ensure tests pass before merge
- Update relevant documentation
- Write clear commit messages

---

## Graph-First Mindset

Before any change:

1. `graphify update .` - Build/update graph
2. Query graph for related files
3. Understand existing patterns
4. Make change
5. Rebuild graph

---

## Decision Logging

All decisions in `.memory/MEMORY.md`:

```markdown
### 2026-04-25 22:00

**Task**: Add graph caching layer

**Changes**:
- `lib/cache.py` - LRU cache
- `api/graph.py` - Integration

**Reason**: Graph queries were 2s+, needed <100ms

**Graph impact**: +2 nodes, +4 edges

**Agent**: Claude Sonnet 4

**Human**: Approved
```

---

## Commit Standards

Use Conventional Commits:

```
feat(scope): description
fix(scope): description  
docs: description
refactor(scope): description
test(scope): description
chore: description
```

---

## Pull Request Template

```markdown
## Summary

Brief description.

## Changes
- File1: change
- File2: change

## Graph Impact
- Nodes: before → after
- Edges: before → after

## Tests
- [ ] Unit tests added
- [ ] All tests passing
- [ ] Coverage ≥80%

## Documentation
- [ ] MEMORY.md logged
- [ ] Relevant docs updated

## Checklist
- [ ] Graph built and current
- [ ] Linter passes
- [ ] Type checker passes
- [ ] No secrets in diff
```

---

## Code Review

Reviewers verify:
- Change matches description
- Tests are meaningful
- Documentation complete
- No security issues
- Guardrails followed

---

## Questions?

Add entry to `MEMORY.md` or open an issue.
