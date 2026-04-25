# Claude Code CLI + NVIDIA Free Models - Full Anthropic Parity

Setup Claude Code CLI to use NVIDIA's free NIM models through a custom translation proxy with **100% Anthropic API compatibility**.

## Quick Start

```bash
cd /Users/shubhamrathod/Workbook/claude-agnostic-setup
bash setup.sh
```

Then in another terminal:
```bash
export ANTHROPIC_BASE_URL="http://localhost:4000"
export ANTHROPIC_API_KEY="any-value"  # Not used - proxy handles NVIDIA auth
claude
```

## What This Does

The proxy translates between Claude Code (Anthropic API format) and NVIDIA NIM models:

```
Claude Code (Anthropic API)
    ↓
HTTP POST /v1/messages (port 4000)
    ↓
Proxy: Anthropic format → NVIDIA format
    ↓
NVIDIA NIM (moonshotai/kimi-k2.5)
```

## Features - 100% Compatible ✅

All Claude Code features work:
- ✅ Text message completion
- ✅ Streaming responses (`claude -p`)
- ✅ Tool calls and function calling
- ✅ Multi-turn conversations
- ✅ System messages
- ✅ Content blocks (text, images, tool_use, tool_result)
- ✅ JSON mode
- ✅ All Claude model names (claude-sonnet-4-6, etc.)

## Manual Setup

### 1. Get NVIDIA API Key (Free)
```bash
# Sign up at https://build.nvidia.com
# Go to https://build.nvidia.com/settings/api-keys
# Generate key (starts with nvapi-)
```

### 2. Start the Proxy
```bash
cd /Users/shubhamrathod/Workbook/claude-agnostic-setup
export NVIDIA_API_KEY="your_key_here"
python proxy.py &
```

Or use the setup script (automated):
```bash
bash setup.sh
```

### 3. Configure Claude Code
```bash
export ANTHROPIC_BASE_URL="http://localhost:4000"
export ANTHROPIC_API_KEY="dummy"  # Any value works
claude
```

## API Testing

### Non-streaming:
```bash
curl -X POST http://localhost:4000/v1/messages \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d '{
    "model":"claude-sonnet-4-6",
    "max_tokens":100,
    "messages":[{"role":"user","content":"Hello"}]
  }' | python3 -m json.tool
```

### Streaming:
```bash
curl -N -X POST http://localhost:4000/v1/messages \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d '{
    "model":"claude-sonnet-4-6",
    "max_tokens":100,
    "stream":true,
    "messages":[{"role":"user","content":"Hello"}]
  }'
```

### Tool calls:
```bash
curl -X POST http://localhost:4000/v1/messages \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d '{
    "model":"claude-sonnet-4-6",
    "max_tokens":100,
    "messages":[{"role":"user","content":"Calculate 25 * 4"}],
    "tools":[{
      "name":"multiply",
      "description":"Multiply numbers",
      "input_schema":{
        "type":"object",
        "properties":{
          "a":{"type":"number"},
          "b":{"type":"number"}
        },
        "required":["a","b"]
      }
    }]
  }' | python3 -m json.tool
```

## Model Mapping

All Claude model names map to NVIDIA's `moonshotai/kimi-k2.5`:
- claude-sonnet-4-6 → kimi-k2.5 ✓
- claude-sonnet-4-5 → kimi-k2.5 ✓
- claude-opus-4-5 → kimi-k2.5 ✓
- claude-3-5-sonnet-20241022 → kimi-k2.5 ✓
- claude-3-opus-20240229 → kimi-k2.5 ✓
- All other Claude 3/4 models ✓

kimi-k2.5 is specifically optimized for:
- Code generation & debugging
- Reasoning tasks
- Tool calling
- Conversational AI

## Rate Limits

NVIDIA free tier: ~40 requests/minute (model-dependent)

## Troubleshooting

**Proxy won't start:**
```bash
# Check port 4000
lsof -i :4000
# Kill existing process
pkill -f proxy.py
```

**Rate limit (429):**
Wait 60 seconds and retry.

**NVIDIA_API_KEY not configured:**
```bash
echo $NVIDIA_API_KEY  # Should show your key
# Restart proxy with env var
env NVIDIA_API_KEY="your_key" python proxy.py &
```

## Files

- `proxy.py` - Main translation proxy (356 lines)
- `config.yaml` - LiteLLM config (fallback)
- `setup.sh` - Launch script
- `.env` - NVIDIA API key
- `SETUP_SUMMARY.md` - Detailed technical documentation

## Technical Details

**Framework:** FastAPI + httpx async
**Translation:** Full Anthropic ↔ NVIDIA format conversion
**Streaming:** Native SSE bidirectional streaming
**Tool calls:** Full lifecycle (init → args → results)

### What Gets Translated:

1. **Request path:**
   - Message format (Anthropic content blocks → OpenAI messages)
   - Tool definitions (Anthropic tools → OpenAI tools)
   - System messages (string + array format)
   - Generation parameters (max_tokens, temperature, stream, etc.)

2. **Response path:**
   - Text extraction (NVIDIA `reasoning` → Anthropic `text`)
   - Tool formatting (OpenAI tool_calls → Anthropic tool_use)
   - Streaming chunks (NVIDIA format → Anthropic SSE)
   - Finish reasons

## License

MIT - Free to use and modify
