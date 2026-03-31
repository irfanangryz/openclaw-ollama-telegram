# 🐛 Issues Faced During Setup

This document logs every problem encountered while building this project and how each one was resolved. Useful for anyone following the same path.

---

## Issue 1 — Invalid JSON Config

**Problem:**
OpenClaw config file had formatting errors — missing brackets, wrong quotes, trailing commas.

**Error seen:**
```
SyntaxError: Unexpected token
```

**Fix:**
- Validate JSON before saving using [jsonlint.com](https://jsonlint.com)
- Use double quotes `"` everywhere (JSON does not accept single quotes)
- No trailing commas after the last item in an object or array

---

## Issue 2 — Telegram Bot Not Responding

**Problem:**
Sent messages to the bot in Telegram but got no reply.

**Causes found:**
- Bot token was missing from config
- `telegram` channel was set to `enabled: false`
- Gateway had not been restarted after config changes

**Fix:**
```bash
# Always restart after editing config
openclaw gateway restart
```

Verify the config block looks exactly like:
```json
"telegram": {
  "enabled": true,
  "botToken": "YOUR_TOKEN_HERE"
}
```

---

## Issue 3 — Ollama Port Already in Use

**Problem:**
Starting Ollama failed because port 11434 was already occupied.

**Error seen:**
```
Error: listen tcp 127.0.0.1:11434: bind: address already in use
```

**Fix:**
```bash
# Find and kill the process using the port
sudo lsof -i :11434
sudo kill -9 <PID>

# Then restart
ollama serve &
```

---

## Issue 4 — Model Not Installed

**Problem:**
OpenClaw tried to use a model that hadn't been pulled yet.

**Error seen:**
```
model not found
```

**Fix:**
```bash
ollama pull phi3:mini
```

Check available models:
```bash
ollama list
```

---

## Issue 5 — System Too Slow / Running Out of RAM

**Problem:**
Initially tried using `phi3` (full size). The system slowed to a crawl on low RAM.

**Fix:**
Switched to the lighter `phi3:mini` model — much faster on limited hardware with acceptable response quality.

```bash
ollama pull phi3:mini
ollama run phi3:mini
```

---

## Issue 6 — OpenClaw Agent Not Running

**Problem:**
Gateway started but messages weren't being processed.

**Error seen:**
```
Agent not running
Anthropic API error
Missing auth profiles
```

**Cause:**
OpenClaw was expecting a cloud API key. Since we're running locally, the agent config needed to point to Ollama instead.

**Fix:**
Re-run onboarding and select the local/Ollama option when prompted:
```bash
openclaw onboard
```

---

## Issue 7 — Checking Logs

**Problem:**
Wasn't sure how to check what was going wrong in the background.

**Fix:**
```bash
# View live gateway logs
journalctl -u openclaw-gateway -f

# Or check OpenClaw logs directly
openclaw logs
```

---

## ✅ Final Working Setup

After resolving all issues above, the working combination was:

| Component | Version / Config |
|-----------|-----------------|
| Model | `phi3:mini` |
| Ollama | Latest stable |
| OpenClaw | Latest via npm |
| Config | Local agent, Telegram enabled |

**Result:** Fully working Telegram AI bot running 100% locally 🎉
