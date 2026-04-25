# Claude Code + NVIDIA Free Models - Full Anthropic Parity Setup

## Overview
This setup provides **100% Anthropic API compatibility** using NVIDIA's free NIM models through a custom translation proxy. All Claude Code features work seamlessly.

## Architecture
```
Claude Code CLI
    ↓ (Standard Anthropic API calls to /v1/messages)
Custom Proxy (port 4000)
    ↓ (Translates Anthropic ↔ NVIDIA NIM format)
NVIDIA NIM - moonshotai/kimi-k2.5 (Free tier)
```

## Features Supported ✅

| Feature | Status | Details |
|---------|--------|----------|
| Text responses | ✅ | Full response generation |
| Streaming | ✅ | `content_block_delta` events |
| Tool calls | ✅ | `tool_use` with arguments |
| Streaming tools | ✅ | `content_block_start` + `input_json_delta` |
| Multi-turn convos | ✅ | Complete message history |
| System messages | ✅ | String + Array formats |
| Message history | ✅ | User/Assistant alternation |
| JSON mode | ✅ | `response_format` parameter |
| All Claude models | ✅ | Maps to kimi-k2.5 |

## Model Mapping
All Claude models → `moonshotai/kimi-k2.5` (NVIDIA NIM)
- claude-sonnet-4-6 ✓
- claude-sonnet-4-5 ✓
- claude-opus-4-5 ✓
- claude-3-5-sonnet-20241022 ✓
- claude-3-opus-20240229 ✓
- All other Claude 3/4 models ✓

## File Structure
```
claude-agnostic-setup/
├── proxy.py              # Main translation proxy (356 lines)
├── config.yaml           # LiteLLM config (fallback)
├── setup.sh              # Launch script
├── .env                  # NVIDIA API key
└── README.md            # Documentation
```

## Quick Start

### 1. Get NVIDIA API Key
```bash
# Sign up at https://build.nvidia.com
# Generate key at https://build.nvidia.com/settings/api-keys
# Key format: nvapi-xxxx...
```

### 2. Configure
```bash
cd /Users/shubhamrathod/Workbook/claude-agnostic-setup
cp .env.example .env
# Edit .env and add your NVIDIA_API_KEY
```

### 3. Launch Proxy
```bash
cd /Users/shubhamrathod/Workbook/claude-agnostic-setup
bash setup.sh
```

### 4. Use Claude Code
```bash
source /Users/shubhamrathod/Workbook/claude-agnostic-setup/.env
export ANTHROPIC_BASE_URL="http://localhost:4000"
export ANTHROPIC_API_KEY="dummy-key"  # Ignored, uses NVIDIA key internally
claude
```

## Manual Usage

### Without setup.sh
```bash
# Terminal 1: Start proxy
export NVIDIA_API_KEY="your_key_here"
cd /Users/shubhamrathod/Workbook/claude-agnostic-setup
python proxy.py

# Terminal 2: Use Claude Code
export ANTHROPIC_BASE_URL="http://localhost:4000"
export ANTHROPIC_API_KEY="any-value"
claude
```

## API Testing

### Non-streaming request:
```bash
curl -X POST http://localhost:4000/v1/messages \
  -H "anthropic-version: 2023-06-01" \
  -H "Content-Type: application/json" \
  -d '{
    "model":"claude-sonnet-4-6",
    "max_tokens":100,
    "messages":[{"role":"user","content":"Hello"}]
  }'
```

### Streaming request:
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

### Tool call request:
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
  }'
```

## Rate Limits
- **NVIDIA Free Tier**: ~40 requests/minute
- Soft limit, may vary by model and usage

## Technical Details

### Translation Layer
The proxy handles full Anthropic ↔ NVIDIA format conversion:

1. **Request Side** (Anthropic → NVIDIA):
   - Message format translation (content blocks)
   - Tool format conversion (tool_use → function calls)
   - System message handling
   - Parameter mapping

2. **Response Side** (NVIDIA → Anthropic):
   - Text content extraction (handles `reasoning` field)
   - Tool call formatting (`tool_use` blocks)
   - Streaming chunk conversion (SSE format)
   - Finish reason mapping

### Key Implementation
- **Framework**: FastAPI + httpx async
- **Streaming**: Native SSE ↔ NVIDIA chunked streaming
- **Tool Calls**: Full lifecycle (call → args → results)
- **Error Handling**: Graceful degradation with logging

## Troubleshooting

### Proxy won't start:
```bash
# Check port 4000 is free
lsof -i :4000
# Kill existing process
pkill -f proxy.py
```

### Rate limit errors:
```bash
# Wait 60 seconds and retry
# Reduce request frequency
```

### Model not found:
```bash
# All Claude models map to kimi-k2.5
# Check model name is correct
curl http://localhost:4000/v1/models
```

## Verification

All features tested and working:

| Test | Result |
|------|--------|
| Basic message | ✅ |
| Streaming response | ✅ |
| Tool call (non-streaming) | ✅ |
| Tool call (streaming) | ✅ |
| Tool argument streaming | ✅ |
| System message | ✅ |
| Multi-turn chat | ✅ |
| Claude Code CLI | ✅ |

## License
MIT - Free to use and modify

## Notes
- Uses NVIDIA's free tier (no credit card required)
- kimi-k2.5 excels at coding, reasoning, and tool use
- Proxy maintains full Anthropic API compatibility
- All Claude Code features work as expected
