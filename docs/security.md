# Security

Security guidelines for Vibecoding.

---

## Core Rule

Never store secrets in the knowledge graph or documentation.

The graph may include file paths and metadata - keep credentials out of filenames and code.

---

## Secret Management

### Never Commit

- API keys
- Database passwords
- Private keys
- `.env` with real credentials
- Hardcoded secrets

### Store Safely

```
project/
├── .env          # gitignored (real secrets)
├── .env.example  # committed (template only)
└── config.py     # reads from environment
```

Access:
```python
import os
key = os.getenv("API_KEY")
if not key:
    raise ValueError("API_KEY missing")
```

---

## Graph Security

### Graph Contents

graphify captures:
- File paths
- Import relationships
- Code structure

**Never** put secrets in paths:
- ❌ `src/credentials_abc123.py`
- ✅ `src/auth.py`

### Graph Storage

`graphify-out/graph.json`:
- Local only
- Gitignored
- Not shared externally

Verify `.gitignore` contains:
```
graphify-out/
```

---

## AI Agent Boundaries

Agents must NOT:
- Execute arbitrary shell commands (unless allowed)
- Access files outside project
- Make unapproved network requests
- Write to system directories
- Modify `.git/` metadata

---

## Input Validation

### Eval is dangerous

```python
# BAD
eval(user_input)

# GOOD
import ast
ast.literal_eval(user_input)
```

### SQL injection

```python
# BAD
cursor.execute(f"SELECT * FROM users WHERE id = {user_id}")

# GOOD
cursor.execute("SELECT * FROM users WHERE id = %s", [user_id])
```

### Path traversal

```python
from pathlib import Path
base = Path("/allowed/dir")
target = (base / user_input).resolve()
if not str(target).startswith(str(base)):
    raise SecurityError("Path traversal")
```

---

## Dependency Security

### Adding Dependencies

1. Check PyPI for reputation
2. Pin versions (not `latest`)
3. Scan for vulnerabilities: `pip-audit`
4. Log addition in MEMORY.md

Example:
```txt
requests==2.31.0  # ✅ pinned
requests>=2.0.0   # ❌ unpinned
```

---

## Authentication

- Rotate keys every 90 days
- Use scoped/restricted keys
- Never commit keys
- Revoke unused keys

---

## Secure Communication

- HTTPS only (never HTTP)
- Certificate validation enabled (`verify=True`)
- No hardcoded endpoints

---

## Audit Trail

MEMORY.md is the audit log. Security events:

```markdown
### 2026-04-25 00:00

**Task**: [SECURITY] Rotate database password

**Changes**:
- `.env` - Updated DB_PASSWORD

**Reason**: Quarterly rotation

**Agent**: Human

**Human**: Approved
```

---

## Incident Response

### Secret leaked:
1. Rotate/revoke immediately
2. Check git history: `git log -p | grep -i key`
3. Force-push removal if committed
4. Log incident in MEMORY.md

### Vulnerability found:
1. Document in MEMORY.md
2. Assess impact
3. Develop fix
4. Test thoroughly
5. Deploy
6. Notify if needed

---

## Pre-Commit Checklist

- [ ] No secrets in code (`git secrets --scan`)
- [ ] No secrets in diff (`git diff | grep -i password`)
- [ ] No secrets in graph (check `graph.json`)
- [ ] Dependencies up to date
- [ ] Input validation on public endpoints
- [ ] SQL queries parameterized
- [ ] Error messages don't leak info

---

**See also**: `GUARDRAILS.md` for safety rules.
