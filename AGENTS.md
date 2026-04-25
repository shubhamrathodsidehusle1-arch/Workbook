# AGENTS.md

**Context file for AI agent transitions** - This document helps maintain context when switching between Claude, Cursor, GitHub Copilot, and other AI assistants.

---

## Project Snapshot

| Attribute | Value |
|-----------|-------|
| **Project Name** | Claude Agnostic Setup |
| **Purpose** | NVIDIA NIM proxy for Claude Code CLI with 100% Anthropic API compatibility |
| **Primary Language** | Python 3.8+ |
| **Framework** | FastAPI + httpx |
| **Main Entry** | `claude-agnostic-setup/proxy.py` |
| **Launch Script** | `claude-agnostic-setup/setup.sh` |
| **Port** | 4000 |
| **Status** | ✅ Production ready |

---

## Quick Context

This project translates between Anthropic's API format (used by Claude Code CLI) and NVIDIA's NIM API format. It allows using **free NVIDIA models** (specifically `moonshotai/kimi-k2.5`) instead of paid Anthropic models.

```
Claude Code → Proxy (localhost:4000) → NVIDIA NIM (kimi-k2.5)
```

**Key insight**: All Claude model names (`claude-sonnet-4-6`, `claude-opus-4-5`, etc.) map to the single free NVIDIA model `moonshotai/kimi-k2.5`.

---

## Environment Setup (Critical)

### Required Environment Variables

```bash
# NVIDIA API Key (required for proxy)
export NVIDIA_API_KEY="nvapi-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
# Get from: https://build.nvidia.com/settings/api-keys

# Claude Code configuration (point to proxy)
export ANTHROPIC_BASE_URL="http://localhost:4000"
export ANTHROPIC_API_KEY="dummy"  # Ignored, but required
```

### Virtual Environment

```bash
# Located at repo root
source /Users/shubhamrathod/Workbook/.venv/bin/activate

# Dependencies: fastapi, uvicorn, httpx
# Installed automatically by setup.sh if missing
```

---

## Common Tasks

### Start the Proxy

```bash
cd /Users/shubhamrathod/Workbook/claude-agnostic-setup
bash setup.sh  # Automated: kills old, starts new, health checks
```

### Manual Proxy Start (if setup.sh fails)

```bash
cd /Users/shubhamrathod/Workbook/claude-agnostic-setup
export NVIDIA_API_KEY="nvapi-xxx"
python proxy.py  # Foreground, see logs directly
```

### Test if Proxy is Working

```bash
# Health check
curl http://localhost:4000/health

# List available models
curl http://localhost:4000/v1/models -H "x-api-key: dummy"

# Test message
curl -X POST http://localhost:4000/v1/messages \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d '{"model":"claude-sonnet-4-6","max_tokens":50,"messages":[{"role":"user","content":"Hello"}]}'
```

### Stop the Proxy

```bash
pkill -f proxy.py
# Or if you know the PID: kill <PID>
```

### Check Logs

```bash
# If started via setup.sh
tail -f /tmp/proxy.log

# If running in foreground, logs go to terminal
```

---

## Architecture Details

### File Structure

```
/Users/shubhamrathod/Workbook/
├── .claude/CLAUDE.md          # Claude-specific guidance
├── .claude/settings.json      # Claude Code settings (if exists)
├── AGENTS.md                  # This file - agent context
├── claude-agnostic-setup/
│   ├── proxy.py               # Main FastAPI server (~356 lines)
│   ├── setup.sh               # Launch automation
│   ├── config.yaml            # LiteLLM config (fallback)
│   ├── .env                   # NVIDIA_API_KEY stored here
│   ├── .env.example           # Template
│   ├── README.md              # User docs
│   └── SETUP_SUMMARY.md       # Technical deep-dive
├── workspace/                 # Empty - safe for experiments
├── graphify-out/              # Output directory
└── .venv/                     # Python venv
```

### Translation Layers

**Request (Anthropic → NVIDIA):**
- Content blocks → OpenAI message format
- `tool_use` blocks → function calls
- System messages (string/array) → system role
- `max_tokens`, `temperature`, `top_p`, `stream` pass through

**Response (NVIDIA → Anthropic):**
- Text from `content` or `reasoning` fields
- `tool_calls` → `tool_use` blocks
- SSE chunks → `content_block_delta` events
- Finish reasons: `length`→`max_tokens`, `tool_calls`→`tool_use`

### Model Mapping

All Claude names → `moonshotai/kimi-k2.5`:

| Anthropic Model | Maps To |
|-----------------|---------|
| claude-sonnet-4-6 | moonshotai/kimi-k2.5 |
| claude-opus-4-5 | moonshotai/kimi-k2.5 |
| claude-3-* | moonshotai/kimi-k2.5 |

See `MODEL_MAPPING` dict in `proxy.py:20-33`.

---

## Current State (Last Updated)

- Proxy implementation: Complete and tested
- All major features working: streaming, tools, multi-turn
- LiteLLM config exists but unused (direct proxy preferred)
- Rate limit: ~40 requests/minute (NVIDIA free tier)

---

## Troubleshooting Cheat Sheet

| Issue | Fix |
|-------|-----|
| Port 4000 in use | `lsof -i :4000` then `pkill -f proxy.py` |
| 429 errors | Wait 60s, NVIDIA rate limit |
| NVIDIA_API_KEY not set | Check `echo $NVIDIA_API_KEY`, edit `.env` file |
| Model not found | Use exact Claude model names, they all map correctly |
| Proxy won't start | Check `/tmp/proxy.log` for Python errors |
| Missing dependencies | `pip install fastapi uvicorn httpx` |

---

## Development Notes

- **No tests**: Project has no test suite currently
- **No linting/formatting**: No configured linter (flake8, black, etc.)
- **No CI/CD**: Local development only
- **Python version**: Requires 3.8+
- **Async throughout**: FastAPI + httpx.AsyncClient

---

## Resources

- **NVIDIA API Keys**: https://build.nvidia.com/settings/api-keys
- **NVIDIA Models**: https://build.nvidia.com (free tier)
- **Claude Code CLI**: https://claude.ai/code
- **Anthropic API Docs**: https://docs.anthropic.com

---

## Agent Handoff Notes

**When picking up this project:**

1. Check if proxy is running: `curl http://localhost:4000/health`
2. Verify NVIDIA_API_KEY is set: `echo $NVIDIA_API_KEY`
3. Check `.env` file if key not in environment
4. Look at `/tmp/proxy.log` for recent activity
5. Read `claude-agnostic-setup/README.md` for detailed usage

**When leaving this project:**

1. Note any proxy state changes (started/stopped)
2. Document any API key or config changes
3. Update this file if architecture changes

---

*Last agent context update: Project is stable, working as designed.*
