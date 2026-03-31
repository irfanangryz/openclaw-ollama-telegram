#!/bin/bash

# ============================================================
#  OpenClaw Telegram AI Bot — Start Script
#  Run this every time you want to start the bot
# ============================================================

set -e

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

print_step() {
  echo -e "\n${GREEN}▶ $1${NC}"
}

print_warn() {
  echo -e "${YELLOW}⚠  $1${NC}"
}

# ── Check: Is Ollama already running? ───────────────────────
print_step "Checking Ollama..."

if pgrep -x "ollama" > /dev/null; then
  echo "  Ollama already running ✓"
else
  echo "  Starting Ollama..."
  ollama serve &
  OLLAMA_PID=$!
  echo "  Ollama started (PID: $OLLAMA_PID) ✓"
  sleep 3  # Give Ollama time to initialize
fi

# ── Check: Is the model available? ──────────────────────────
print_step "Verifying phi3:mini model..."

if ollama list | grep -q "phi3:mini"; then
  echo "  phi3:mini ready ✓"
else
  print_warn "phi3:mini not found. Pulling now..."
  ollama pull phi3:mini
fi

# ── Start OpenClaw Gateway ───────────────────────────────────
print_step "Starting OpenClaw gateway..."
echo ""
echo -e "${GREEN}🤖 Bot is live! Open Telegram and send a message to your bot.${NC}"
echo -e "   Press ${YELLOW}Ctrl+C${NC} to stop.\n"

openclaw gateway start
