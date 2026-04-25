# Guardrails

Safety boundaries for Vibecoding.

---

## Allowed

Agents may freely:
- Read any repository file
- Query knowledge graph (`graphify query`, Python API)
- Use MCP tools listed in `.mcp.json`
- Write to `.md` files
- Edit existing code/files (with human review)
- Append to `.memory/MEMORY.md`
- Run `graphify update .`
- Execute read-only commands

---

## Ask First

Log intent to MEMORY.md **before**:

- Deleting files or directories
- Modifying AGENTS.md or GUARDRAILS.md
- Pushing to remote
- Adding new dependencies (to package.json, requirements.txt, etc.)
- Database schema changes (new tables, migrations)
- Deployment operations
- **Using new MCP servers** (not already in `.mcp.json`)
- **Disabling/removing** existing MCP servers
- **Changing MCP configuration** (API keys, env vars)

---

## Forbidden

Never:
- Delete MEMORY.md entries
- Add placeholders (`TODO`, `FIXME`)
- Commit secrets
- Bypass graph queries
- Exceed AGENTS.md line limit (120)
- Remove history from any file

---

## Human Review Required

Changes needing explicit approval:
- Database migrations
- API breaking changes
- Security modifications
- Performance optimizations
- New dependencies
- License changes

---

## Violations

### If agent violates:
1. Stop immediately
2. Log violation in MEMORY.md
3. Human reverts changes
4. Review guardrails understanding

### Repeated violations:
- Agent removed from project
- Changes reverted
- Access restricted

---

## Safety Mechanisms

### Pre-commit
- Scan for secrets
- Verify MEMORY.md updated
- Check graph current

### Pre-push
- Confirm human review
- All tests pass
- Guardrails checklist complete

---

## Exceptions

Rare overrides:
1. Critical security patches
2. Data recovery from backup
3. Emergency rollback

Must log in MEMORY.md **before** action, explain rationale, get retrospective approval.

---

## Reporting

Log violations:

```markdown
### 2026-04-25 21:00

**Task**: Report guardrail violation

**Changes**: N/A

**Reason**: Observed agent attempting X

**Graph**: No change

**Agent**: {model or human}

**Human**: Approved/Rejected
```
