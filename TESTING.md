# Testing

Quality assurance for Vibecoding projects.

---

## Approach

AI-generated code requires extra scrutiny. Use layered testing:

1. **Graph validation** - Ensure knowledge graph builds
2. **Type checking** - All Python code type-hinted
3. **Unit tests** - Test individual functions
4. **Integration tests** - Test component interaction

---

## Commands

```bash
# Build knowledge graph (first step always)
graphify update .

# Type checking
mypy src/          # or pyright, pylance

# Unit tests
pytest tests/unit/

# Integration tests
pytest tests/integration/

# All tests with coverage
pytest --cov=src tests/

# Linting
ruff check .
# or
black --check .
```

---

## Test Requirements

- **New feature**: Unit + integration tests
- **Bug fix**: Regression test for the bug
- **Refactor**: Keep existing tests green
- **CLI tool**: Test each command

Target: **80%+ coverage** for new code.

---

## Verification Checklist

Before marking complete:
- [ ] Graph built: `graphify update .` succeeds
- [ ] Linter passes
- [ ] Type checker passes
- [ ] All tests pass
- [ ] Coverage ≥80%
- [ ] MEMORY.md updated
- [ ] Documentation updated (if needed)

---

## Test Structure

```
project/
├── src/
│   └── module.py
├── tests/
│   ├── unit/
│   │   └── test_module.py
│   ├── integration/
│   │   └── test_integration.py
│   └── conftest.py
```

---

## AI-Generated Tests

Agents can write tests but **humans must verify**:
- Tests are meaningful (not just coverage)
- Edge cases covered
- Assertions are correct
- Mocks/fixtures appropriate

---

## CI/CD Integration

Example GitHub Actions:

```yaml
name: CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
        with:
          python-version: '3.10'
      - run: pip install -r requirements.txt
      - run: graphify update .
      - run: pytest --cov=src tests/
      - run: mypy src/
```

---

## Test Failures

**Never**:
- Merge with failing tests
- Ignore because "works locally"
- Disable permanently

If flaky:
1. Mark as flaky in test name
2. Log in MEMORY.md
3. Plan fix within sprint

---

## Coverage Requirements

| Component | Minimum |
|-----------|---------|
| Core modules | 85% |
| Utilities | 70% |
| CLI tools | 90% |
| New code | 80% |

Check: `pytest --cov=src --cov-report=html`

---

## Debugging

If tests fail:
1. Rebuild graph: `graphify update .`
2. Read recent MEMORY.md entries
3. Query graph for affected files
4. Check for recent breaking changes

---

**See also**: `STYLEGUIDE.md` for test code conventions.
