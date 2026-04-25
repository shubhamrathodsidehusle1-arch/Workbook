# API Reference

Technical reference for Vibecoding tools.

---

## Knowledge Graph

### Build Graph

```bash
graphify update .
```

Updates `graphify-out/graph.json` with current project state.

### Query Graph

```bash
graphify query "where is the auth module?"
graphify explain "src/api/auth.py"
graphify path "src/main.py" "src/db/models.py"
```

---

## Python API

### Load Graph

```python
import json
from pathlib import Path

graph_path = Path("graphify-out/graph.json")
with graph_path.open() as f:
    graph = json.load(f)

nodes = graph["nodes"]
edges = graph["links"]
```

### Query Examples

```python
# Find files by type
py_files = [n for n in nodes if n.get("file_type") == "py"]

# Get god nodes (most connected)
from collections import Counter
degrees = Counter()
for e in edges:
    degrees[e["source"]] += 1
    degrees[e["target"]] += 1
top10 = degrees.most_common(10)

# Find imports of a file
imports = [e for e in edges 
           if e.get("type") == "imports" 
           and e["target"] == "auth.py"]
```

---

## Graph Schema

**Node**:
```python
{
    "id": "unique_id",
    "name": "file_or_symbol_name",
    "file_type": "py|md|js|...",
    "path": "relative/path/to/file",
    "size": 1024,           # bytes
    "lines": 42,           # line count
    "language": "python"
}
```

**Edge**:
```python
{
    "source": "node_id_1",
    "target": "node_id_2", 
    "type": "imports|calls|contains|references",
    "line": 42            # optional line number
}
```

---

## Command Reference

| Command | Purpose |
|---------|---------|
| `graphify update .` | Build/update knowledge graph |
| `graphify query "?"` | Natural language query |
| `graphify path A B` | Shortest path between nodes |
| `graphify explain X` | Explain node and neighbors |
| `graphify merge-graphs` | Combine multiple graphs |

---

## Graph Query Cookbook

### Find all files in a directory
```python
dir_nodes = [n for n in nodes 
             if n["path"].startswith("src/auth/")]
```

### Find dependencies of a file
```python
deps = [e["target"] for e in edges 
        if e["source"] == file_id]
```

### Find dependents (who imports this)
```python
users = [e["source"] for e in edges
         if e["target"] == file_id]
```

### Get degree (connection count)
```python
from collections import defaultdict
deg = defaultdict(int)
for e in edges:
    deg[e["source"]] += 1
    deg[e["target"]] += 1
```

---

## Output Formats

Graph JSON: `graphify-out/graph.json`

Stats summary (from `ARCHITECTURE.md`):
- Total nodes
- Total edges  
- File type distribution
- Top god nodes

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| `graphify: command not found` | `pip install graphify` |
| Empty graph | Run `graphify update .` first |
| Stale data | Delete `graphify-out/` and rebuild |
| Slow on large project | Use `--max-depth` flag |

---

## See Also

- `ENVIRONMENT.md` - Installation
- `docs/PATTERNS.md` - Query patterns
- `docs/SECURITY.md` - Graph security
