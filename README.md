# Awesomate for Claude

Your business numbers, sites and automations in Claude.

[Awesomate](https://awesomate.ai) runs a business's websites, automations (n8n), Knowledge Base and numbers in one hub. This plugin connects your Awesomate account to Claude, so you can ask about your business in plain words, build dashboards from your own numbers, and have Claude prepare drafts that you approve in the hub.

## What's in it

- **The Awesomate connector** (`.mcp.json`): the remote MCP server at `https://mcp.awesomate.ai/mcp`. You sign in to the Awesomate hub and press Connect; nothing is installed on your computer and no key is stored in this plugin.
- **One skill, "Awesomate numbers, drafts and dashboards"** (`skills/numbers-drafts-dashboards/`): how Claude should chart your numbers (start from the table list, aggregate in SQL, show the SQL), keep to totals and never a person's details, read your business details before writing in your name, and leave every approval to a person in the hub.

## Use it

1. Add the plugin from the Claude directory, then open its **Connectors** tab and connect Awesomate. Sign in to the hub and press **Connect**. In Claude Code you can also run:

   ```
   /plugin marketplace add itmooti/awesomate-plugins
   /plugin install awesomate@awesomate
   ```
2. Ask, for example:
   - "Build me a dashboard of my leads and website visits by month this year."
   - "Which automations failed this week, and why?"
   - "What's my AI visibility score, and what should I fix first?"
   - "Turn our opening hours page into draft FAQ answers for me to check."

You need an Awesomate account (every plan can connect). Dashboards need a Claude plan that has artifacts. Team members connect as themselves once the account owner turns on their Claude login.

The full guide: [Awesomate in Claude and ChatGPT](https://hub.awesomate.ai/docs/mcp/guides/claude-and-chatgpt/).

## Data

- Claude sends the connector's tool calls (for example "list my sites" or a SQL query over your numbers) to `mcp.awesomate.ai`, signed in as you. Awesomate answers with your account's data and keeps an audit record of each action. Awesomate never receives your conversation.
- The numbers are totals only: no table holds a person's name or contact details, and fields marked Sensitive are left out.
- What the connection may read and change is limited by your plan and, for a team member, by their own access. Claude never sends, approves or deletes on its own: emails, FAQ answers, agents and automations are approved by a person in the hub.
- You can disconnect at any time in the hub (Settings, Integrations, Every key) or in Claude.
- This plugin itself runs no code and stores nothing. It holds a connector address and a skill written in Markdown.

Privacy policy: https://awesomate.ai/privacy-policy/ . Terms: https://awesomate.ai/terms/ .

## Support

Email hello@awesomate.ai, or open a support ticket from the Awesomate hub.
