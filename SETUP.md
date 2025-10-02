# Setup Guide - n8n Personal Productivity Voice Assistant

Complete step-by-step guide to deploy this workflow.

## Table of Contents

- [Phase 1: Import Workflows](#phase-1-import-workflows-into-n8n)
- [Phase 2: Configure Slack](#phase-2-set-up-slack)
- [Phase 3: Configure OpenAI](#phase-3-set-up-openai)
- [Phase 4: Configure Trello](#phase-4-set-up-trello)
- [Phase 5: Configure Outlook](#phase-5-set-up-outlook-calendar)
- [Phase 6: Configure Todoist](#phase-6-set-up-todoist)
- [Phase 7: Connect Sub-Workflows](#phase-7-connect-sub-workflows-to-main-workflow)
- [Phase 8: Test](#phase-8-test-your-workflow)
- [Troubleshooting](#troubleshooting)

---

## Phase 1: Import Workflows into n8n

### Step 1: Import Sub-Workflows First

1. **Open your n8n instance** and log in
2. Click **+ Add workflow** (top right)
3. Click the **three dots menu (⋮)** → **Import from File**

4. **Import Trello Tool:**
   - Copy contents of `trello-tool.json`
   - Paste into n8n import dialog
   - Click **Import**
   - Name it: "Trello Tool"
   - Click **Save**
   - **Copy the workflow ID** from the URL (e.g., `/workflow/123` → ID is `123`)

5. **Repeat for Outlook Calendar Tool:**
   - Import `outlook-calendar-tool.json`
   - Name it: "Outlook Calendar Tool"
   - Copy the workflow ID

6. **Repeat for Todoist Tool:**
   - Import `todoist-tool.json`
   - Name it: "Todoist Tool"
   - Copy the workflow ID

**📝 Save these three workflow IDs - you'll need them later!**

### Step 2: Import Main Workflow

1. Import `main-workflow.json`
2. Name it: "Personal Productivity Voice Assistant"
3. **Don't activate yet!**

---

## Phase 2: Set Up Slack

### Step 1: Create Slack App

1. Go to https://api.slack.com/apps
2. Click **Create New App** → **From Scratch**
3. **App Name:** "Productivity Assistant"
4. Select your workspace
5. Click **Create App**

### Step 2: Configure Bot Permissions

1. In left sidebar, click **OAuth & Permissions**
2. Scroll to **Bot Token Scopes**
3. Add these scopes:
   - `app_mentions:read` - Receive @mentions
   - `chat:write` - Send messages
   - `files:read` - Download voice notes
   - `channels:history` - Read channels
   - `groups:history` - Read private channels

4. Scroll to top, click **Install to Workspace**
5. Click **Allow**
6. **Copy the Bot User OAuth Token** (starts with `xoxb-`)

### Step 3: Create Slack Credential in n8n

1. In n8n, open the main workflow
2. Click on the **Slack Trigger** node
3. Click **Credentials** → **Create New**
4. Select **Slack OAuth2 API**
5. Paste the bot token in **Access Token**
6. Click **Save**
7. Apply this credential to all Slack nodes

### Step 4: Enable Slack Events

1. **In n8n**, activate the main workflow
2. Click the **Slack Trigger** node
3. **Copy the Production Webhook URL**

4. **Back in Slack app settings:**
   - Click **Event Subscriptions**
   - Toggle **Enable Events** to ON
   - Paste the webhook URL in **Request URL**
   - Wait for green "Verified" checkmark

5. Under **Subscribe to bot events**, add:
   - `app_mention`

6. Click **Save Changes**
7. **Reinstall the app** (Slack will prompt you)

---

## Phase 3: Set Up OpenAI

### Step 1: Get API Key

1. Go to https://platform.openai.com/api-keys
2. Click **+ Create new secret key**
3. Name it "n8n Productivity Assistant"
4. Copy the key (starts with `sk-`)

### Step 2: Create Credential in n8n

1. In the main workflow, click the **AI Agent** node
2. Click **Credentials** → **Create New**
3. Select **OpenAI API**
4. Paste your API key
5. Click **Save**
6. Also apply to the **Transcribe Voice Note** node

---

## Phase 4: Set Up Trello

### Step 1: Get API Credentials

1. Go to https://trello.com/app-key
2. Copy your **API Key**
3. Click the **Token** link to generate a token
4. Copy the **Token**

### Step 2: Create Credential in n8n

1. Open the **Trello Tool** sub-workflow
2. Click the **Create Trello Card** node
3. Click **Credentials** → **Create New**
4. Select **Trello API**
5. Paste API Key and Token
6. Click **Save**

### Step 3: Configure Default Board

1. In the **Create Trello Card** node:
   - Click **Board ID** dropdown
   - Select your default project board
   - Click **List ID** dropdown
   - Select your default list (e.g., "To Do")
2. Click **Save** workflow

---

## Phase 5: Set Up Outlook Calendar

### Step 1: Create OAuth Credential

1. Open the **Outlook Calendar Tool** sub-workflow
2. Click the **Create Outlook Event** node
3. Click **Credentials** → **Create New**
4. Select **Microsoft Outlook OAuth2 API**
5. Click **Connect my account**
6. Sign in with Microsoft
7. Grant calendar permissions
8. Click **Save**

---

## Phase 6: Set Up Todoist

### Option A: OAuth2 (Recommended)

1. Open the **Todoist Tool** sub-workflow
2. Click the **Create Todoist Task** node
3. Click **Credentials** → **Create New**
4. Select **Todoist OAuth2 API**
5. Click **Connect my account**
6. Sign in and grant permissions
7. Click **Save**

### Option B: API Token

1. Go to https://todoist.com/prefs/integrations
2. Copy your API token
3. In n8n, create **Todoist API** credential
4. Paste token and save

---

## Phase 7: Connect Sub-Workflows to Main Workflow

### Link the Tools

1. Open the **main workflow**
2. Click the **Trello Tool** node
3. In **Workflow ID** field, paste the Trello Tool workflow ID
4. Click the **Outlook Calendar Tool** node
5. Paste the Outlook Calendar Tool workflow ID
6. Click the **Todoist Tool** node
7. Paste the Todoist Tool workflow ID
8. Click **Save**

### Activate All Workflows

1. Open **Trello Tool** → Click **Activate** (top right)
2. Open **Outlook Calendar Tool** → Click **Activate**
3. Open **Todoist Tool** → Click **Activate**
4. Open **Main Workflow** → Ensure it's **Activated**

---

## Phase 8: Test Your Workflow

### Test 1: Text Message

1. In Slack, go to any channel
2. Type:
   ```
   @Productivity Assistant Add "Test task from setup" to my Trello board
   ```
3. Wait 3-5 seconds
4. You should receive a confirmation with a Trello card link

### Test 2: Voice Note

1. Record a voice message in Slack
2. In the same message, @mention your bot
3. Wait 5-8 seconds
4. You should get transcription + confirmation

### Test 3: Multi-Tool

1. Try:
   ```
   @Productivity Assistant Add "Prepare presentation" to my projects 
   and block 2 hours tomorrow for working on it
   ```
2. Should create both Trello card AND calendar event

---

## Troubleshooting

### Bot doesn't respond

**Check:**
- Is main workflow activated?
- Did you reinstall Slack app after enabling events?
- Is webhook verified in Slack Event Subscriptions?

**Solution:**
- Deactivate and reactivate workflow
- Check execution logs in n8n

### Voice transcription fails

**Check:**
- OpenAI API key valid?
- Audio format supported? (mp3, wav, webm, mp4)
- Bot has `files:read` permission?

**Solution:**
- Try shorter voice note
- Check OpenAI usage limits

### Tools not being called

**Check:**
- Sub-workflow IDs correct in tool nodes?
- All sub-workflows activated?
- Credentials configured in sub-workflows?

**Solution:**
- Double-check workflow IDs
- Test sub-workflows manually

### Invalid credentials

**Check:**
- All nodes have credentials assigned?
- OAuth tokens not expired?

**Solution:**
- Reconnect expired credentials
- Re-authorize OAuth connections

---

## Security Best Practices

1. Never commit credentials to git
2. Use OAuth2 when possible
3. Regularly rotate API keys
4. Monitor n8n execution logs
5. Restrict Slack app to specific channels if needed

---

## Performance Tips

1. Keep voice notes under 2 minutes
2. Speak clearly for better transcription
3. Use specific keywords for better AI routing
4. Monitor OpenAI usage and costs

---

## Next Steps

- Review `EXAMPLES.md` for more command ideas
- Customize AI Agent prompt for your workflow
- Add team members to Slack channels
- Consider adding more tools (Google Tasks, Notion, etc.)

---

**🎉 Congratulations! Your voice assistant is live!**
