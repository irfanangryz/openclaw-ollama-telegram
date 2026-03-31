# 🤖 OpenClaw Telegram AI Bot

> A fully self-hosted AI assistant running locally with Ollama + Phi models, connected to Telegram — no cloud costs, no data leaks.

![Stack](https://img.shields.io/badge/Stack-OpenClaw%20%7C%20Ollama%20%7C%20Telegram-blue?style=flat-square)
![Model](https://img.shields.io/badge/Model-Phi3%20mini-green?style=flat-square)
![Local](https://img.shields.io/badge/Runs-100%25%20Local-orange?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-lightgrey?style=flat-square)

---

## 📌 What This Project Does

This project connects a **local AI model** (Phi3 via Ollama) to a **Telegram bot** using OpenClaw as the gateway. Everything runs on your own machine — no OpenAI API, no monthly bills.

**Architecture:**

```
Telegram ──► OpenClaw Gateway ──► Ollama ──► Phi3 mini (local)
```

---

## ✨ Features

- 💬 Chat with AI directly from Telegram
- 🧠 Uses Phi3 mini — fast and lightweight
- 💻 100% local — no API costs
- 🔒 Private — your data never leaves your machine
- ⚡ Works on low-spec hardware

---

## 🧰 Requirements

| Tool | Version |
|------|---------|
| Node.js | v18 or higher |
| npm | v9+ |
| Ollama | Latest |
| OS | Linux / macOS / WSL |

---

## 🚀 Quick Start

### 1. Clone this repo

```bash
git clone https://github.com/YOUR_USERNAME/openclaw-telegram-bot.git
cd openclaw-telegram-bot
```

### 2. Run the setup script

```bash
chmod +x setup.sh
./setup.sh
```

### 3. Get your Telegram Bot Token

1. Open Telegram → search **@BotFather**
2. Send `/newbot` and follow the steps
3. Copy the token you receive

### 4. Configure OpenClaw

Edit your OpenClaw config file and add your token:

```json
{
  "channels": {
    "telegram": {
      "enabled": true,
      "botToken": "YOUR_TELEGRAM_BOT_TOKEN"
    }
  }
}
```

### 5. Start the bot

```bash
./run.sh
```

### 6. Test it

Open Telegram, find your bot, and send:

```
hello
```

---

## 📁 Project Structure

```
openclaw-telegram-bot/
├── README.md         # This file
├── setup.sh          # One-time installation script
├── run.sh            # Start the bot
├── issues.md         # Problems encountered & solutions
└── .gitignore        # Keeps secrets out of git
```

---

## ⚠️ Security — Read This

**Never commit your bot token to GitHub.**

This repo includes a `.gitignore` that excludes:
- Config files with tokens
- `.openclaw/` directory
- `.env` files

If you accidentally push a token, **revoke it immediately** via BotFather (`/mybots` → select bot → API Token → Revoke).

---

## 🐛 Known Issues

See [`issues.md`](./issues.md) for a full list of problems encountered during setup and how they were resolved.

---

## 🛣️ Roadmap

- [ ] Add conversation memory
- [ ] Support multiple Telegram users
- [ ] Web UI dashboard
- [ ] Deploy to VPS / cloud
- [ ] Switch models via Telegram command

---

## 👨‍💻 Author

**Irfan** — built this as a personal project to run AI locally without any cloud dependency.

---

## 📄 License

MIT — free to use, modify, and share.
