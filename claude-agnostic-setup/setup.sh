#!/bin/bash

# Claude Code CLI Setup with NVIDIA Free Models
# Uses moonshotai/kimi-k2.5 + Anthropic-compatible proxy

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "=== Claude Code + NVIDIA Full Proxy ==="
echo ""

# Check if .env exists
if [ ! -f .env ]; then
    echo "ERROR: .env file not found!"
    echo "Please copy .env.example to .env and add your NVIDIA API key:"
    echo "  cp .env.example .env"
    echo "  Then edit .env and add your NVIDIA API key from https://build.nvidia.com/settings/api-keys"
    exit 1
fi

# Load environment variables
source .env

# Check if NVIDIA_API_KEY is set
if [ -z "$NVIDIA_API_KEY" ] || [[ "$NVIDIA_API_KEY" == nvapi-* ]] && [ ${#NVIDIA_API_KEY} -lt 20 ]; then
    echo "ERROR: NVIDIA_API_KEY not set or invalid!"
    echo "Please edit .env and add your actual NVIDIA API key (starts with nvapi-)."
    exit 1
fi

# Activate virtual environment
if [ -f /Users/shubhamrathod/Workbook/.venv/bin/activate ]; then
    source /Users/shubhamrathod/Workbook/.venv/bin/activate
    echo "Activated virtual environment"
else
    echo "WARNING: Virtual environment not found"
    echo "Continuing without venv..."
fi

# Check if httpx is installed (required for proxy)
python3 -c "import httpx" 2>/dev/null || {
    echo "Installing required packages (httpx, fastapi)..."
    pip install httpx fastapi uvicorn 2>&1 | tail -5
}

# Kill any existing proxy processes
echo "Stopping any existing proxy processes..."
pkill -f "proxy.py" 2>/dev/null || true
sleep 2

echo ""
echo "Starting Anthropic-NVIDIA Proxy Server..."
echo "Proxy will be available at: http://localhost:4000"
echo "Anthropic endpoint: http://localhost:4000/v1/messages"
echo ""

# Start proxy in the background
env NVIDIA_API_KEY="$NVIDIA_API_KEY" nohup python proxy.py > /tmp/proxy.log 2>&1 &
PROXY_PID=$!

echo "Proxy started with PID: $PROXY_PID"
echo "Logging to: /tmp/proxy.log"
echo ""

# Wait for proxy to be ready
echo "Waiting for proxy to be ready..."
for i in {1..15}; do
    if curl -s --max-time 2 http://localhost:4000/health > /dev/null 2>&1; then
        echo "✓ Proxy is ready!"
        break
    fi
    sleep 1
done

# Verify proxy is working
echo ""
echo "Testing proxy..."
MODELS=$(curl -s --max-time 10 http://localhost:4000/v1/models -H "x-api-key: dummy" | python3 -c "import sys,json; print(len(json.load(sys.stdin)['data']))" 2>/dev/null || echo "0")
if [ "$MODELS" -gt "0" ] 2>/dev/null; then
    echo "✓ Proxy is working! Found $MODELS Claude models."
else
    echo "⚠ Proxy may not be working. Check /tmp/proxy.log for details."
fi

# Set environment variables for Claude Code
export ANTHROPIC_BASE_URL="http://localhost:4000"
export ANTHROPIC_API_KEY="dummy-key"

echo ""
echo "=== Environment Variables Set ==="
echo "ANTHROPIC_BASE_URL=$ANTHROPIC_BASE_URL"
echo "ANTHROPIC_API_KEY=$ANTHROPIC_API_KEY"
echo ""
echo "You can now run 'claude' to start Claude Code CLI"
echo "The CLI will use NVIDIA free models (moonshotai/kimi-k2.5)"
echo ""
echo "To stop the proxy, run: kill $PROXY_PID"
echo ""
echo "Test the proxy with:"
echo "  curl -X POST http://localhost:4000/v1/messages \\"
echo "    -H 'anthropic-version: 2023-06-01' \\"
echo "    -H 'Content-Type: application/json' \\"
echo "    -d '"'"'{"model":"claude-sonnet-4-6","max_tokens":100,"'"'
echo "    -d '{\"model\":\"claude-sonnet-4-6\",\"max_tokens\":100,"
echo "      \"messages\":[{\"role\":\"user\",\"content\":\"Hello\"}]}'"'
