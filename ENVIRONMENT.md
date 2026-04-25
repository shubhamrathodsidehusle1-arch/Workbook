# Environment

Setup instructions for Vibecoding development.

---

## Prerequisites

- Python 3.10+
- graphify package
- Git
- AI agent of choice (Claude Code, Continue, etc.)

---

## Installation

```bash
# Install graphify
pip install graphify

# Verify
graphify --version
```

---

## Initial Setup

```bash
# Build initial knowledge graph
graphify update .

# Check memory
cat .memory/MEMORY.md

# Read agent instructions
cat AGENTS.md
```

---

## Directory Structure

```
.
├── AGENTS.md              # Agent instructions (read first)
├── WORKFLOWS.md           # Development workflows
├── ENVIRONMENT.md         # This file
├── STYLEGUIDE.md          # Code conventions
├── GUARDRAILS.md          # Safety boundaries
├── ARCHITECTURE.md        # System design
├── CHANGELOG.md           # Version history
├── CONTRIBUTING.md        # How to contribute
├── CODE_OF_CONDUCT.md     # Behavior guidelines
├── VIBECODING.md          # Philosophy
├── .memory/               # Append-only logs
│   └── MEMORY.md
├── docs/                  # Technical reference
│   ├── API.md
│   ├── PATTERNS.md
│   └── SECURITY.md
├── graphify-out/          # Generated knowledge graph
│   └── graph.json
└── workspace/             # Active development
```

---

## Graphify CLI

Build and query the knowledge graph:

```bash
# Update graph (rebuild from source)
graphify update .

# Query with natural language
graphify query "how does authentication work?"

# Find shortest path between files
graphify path "src/main.py" "src/db.py"

# Explain a specific node
graphify explain "src/api/auth.py"
```

---

## Troubleshooting

### "graphify: command not found"

```bash
pip install graphify
# Or with venv
python3 -m pip install graphify
```

### Graph not updating

```bash
# Force rebuild
rm -rf graphify-out
graphify update .
```

### Query returns nothing

Build graph first: `graphify update .`

---

## Next

- Read `VIBECODING.md` for philosophy
- See `WORKFLOWS.md` for common tasks
- Check `STYLEGUIDE.md` for conventions
