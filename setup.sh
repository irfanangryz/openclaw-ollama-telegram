#!/bin/bash

# ============================================================
#  OpenClaw Telegram AI Bot — Setup Script
#  Run once to install all dependencies
# ============================================================

set -e  # Exit on any error

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

print_step() {
  echo -e "\n${GREEN}▶ $1${NC}"
}

print_warn() {
  echo -e "${YELLOW}⚠  $1${NC}"
}

print_error() {
  echo -e "${RED}✗  $1${NC}"
}

# ── Step 1: Check Node.js ────────────────────────────────────
print_step "Checking Node.js..."

if ! command -v node &> /dev/null; then
  print_error "Node.js not found. Please install Node.js v18+ from https://nodejs.org"
  exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
  print_error "Node.js v18+ required. Found: $(node -v)"
  exit 1
fi

echo "  Node.js $(node -v) ✓"

# ── Step 2: Install OpenClaw ─────────────────────────────────
print_step "Installing OpenClaw..."
npm install -g openclaw
echo "  OpenClaw installed ✓"

# ── Step 3: Install Ollama ───────────────────────────────────
print_step "Installing Ollama..."

if command -v ollama &> /dev/null; then
  echo "  Ollama already installed ✓"
else
  curl -fsSL https://ollama.com/install.sh | sh
  echo "  Ollama installed ✓"
fi

# ── Step 4: Pull AI Model ────────────────────────────────────
print_step "Pulling Phi3 mini model (this may take a few minutes)..."
ollama pull phi3:mini
echo "  Model ready ✓"

# ── Step 5: OpenClaw Onboarding ──────────────────────────────
print_step "Running OpenClaw setup..."
print_warn "When prompted, skip any cloud/API keys — we're running fully local."
openclaw onboard

# ── Done ─────────────────────────────────────────────────────
echo ""
echo -e "${GREEN}✅ Setup complete!${NC}"
echo ""
echo "Next steps:"
echo "  1. Add your Telegram bot token to the OpenClaw config"
echo "  2. Run: ./run.sh"
echo ""
