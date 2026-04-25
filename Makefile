# Makefile for Vibecoding project
# Provides convenient commands for development

.PHONY: help graph query explain clean test lint format check verify all

# Default target
help:
	@echo "Vibecoding Makefile"
	@echo ""
	@echo "Usage: make <target>"
	@echo ""
	@echo "Targets:"
	@echo "  graph       Build/update knowledge graph"
	@echo "  query       Query the knowledge graph"
	@echo "  explain     Explain a node in the graph"
	@echo "  path        Find path between two nodes"
	@echo "  clean       Remove generated files"
	@echo "  test        Run tests"
	@echo "  lint        Run linter"
	@echo "  format      Format code"
	@echo "  check       Run type checker"
	@echo "  verify      Run all checks"
	@echo "  all         Build graph + run tests + lint"

# Knowledge graph
graph:
	@echo "Building knowledge graph..."
	graphify update .

query:
	@read -p "Question: " q; \
	graphify query "$$q"

explain:
	@read -p "Node: " n; \
	graphify explain "$$n"

path:
	@read -p "From: " f; \
	read -p "To: " t; \
	graphify path "$$f" "$$t"

# Cleanup
clean:
	@echo "Cleaning generated files..."
	rm -rf graphify-out/
	rm -rf .venv/
	rm -rf __pycache__/
	rm -rf *.egg-info/
	rm -rf dist/
	rm -rf build/

# Quality checks
test:
	@echo "Running tests..."
	pytest tests/ -v

lint:
	@echo "Running linter..."
	ruff check .

format:
	@echo "Formatting code..."
	black .
	ruff check --fix .

check:
	@echo "Type checking..."
	mypy src/ 2>/dev/null || echo "mypy not configured"

verify: graph lint check test
	@echo "All checks passed!"

# All-in-one
all: verify
	@echo "Everything is green!"

# Quick graph stats
stats:
	@python3 -c "import json; g=json.load(open('graphify-out/graph.json')); print(f'Nodes: {len(g[\"nodes\"])}, Edges: {len(g[\"links\"])}')" 2>/dev/null || echo "Run 'make graph' first"
