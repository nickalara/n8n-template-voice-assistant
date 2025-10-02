# n8n Personal Productivity Voice Assistant

> **Status:** Ready for deployment  
> **Version:** 1.0.0  
> **License:** MIT

An AI-powered voice assistant for Slack that intelligently manages your tasks across Trello, Outlook Calendar, and Todoist using natural language commands.

## 🎯 Quick Links

- [Setup Guide](SETUP.md) - Complete deployment instructions
- [Example Commands](EXAMPLES.md) - Usage examples and patterns
- [Architecture](ARCHITECTURE.md) - Technical documentation

## 📦 What's Included

- `main-workflow.json` - Main workflow with Slack + AI agent
- `trello-tool.json` - Trello card creation sub-workflow
- `outlook-calendar-tool.json` - Calendar event sub-workflow
- `todoist-tool.json` - Task creation sub-workflow

## ⚡ Quick Start

1. Import all 4 workflows into n8n
2. Configure credentials (Slack, OpenAI, Trello, Outlook, Todoist)
3. Link sub-workflows to main workflow
4. Activate and test!

See [SETUP.md](SETUP.md) for detailed instructions.

## 🎤 Example Usage

```
@Productivity Assistant Add "Q4 Planning" to my Trello 
and block 3 hours tomorrow afternoon to work on it
```

**Result:**
- ✅ Trello card created with link
- 📅 Calendar event scheduled
- 💬 Confirmation in Slack

## 🛠️ Built With

- [n8n](https://n8n.io) - Workflow automation
- [OpenAI GPT-4](https://openai.com) - AI agent & transcription
- [Slack](https://slack.com) - Communication platform
- [Trello](https://trello.com) - Project management
- [Microsoft Outlook](https://outlook.com) - Calendar
- [Todoist](https://todoist.com) - Task management

## 📝 License

MIT License - see LICENSE file for details

## 🤝 Contributing

Contributions welcome! Please open an issue or PR.

---

**Made with ❤️ for productivity enthusiasts**
