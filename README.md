# Awesomate for Claude

Run your business from Claude.

[Awesomate](https://awesomate.ai) runs a business's websites, automations (n8n), Knowledge Base and numbers in one hub. This plugin connects your Awesomate account to Claude, so you can ask about your business in plain words, check your websites and automations, answer questions from your Knowledge, chart your numbers, and have Claude prepare drafts that you approve in the hub.

## What's in it

- **The Awesomate connector** (`.mcp.json`): the remote MCP server at `https://mcp.awesomate.ai/mcp`. You sign in to the Awesomate hub and press Connect; nothing is installed on your computer and no key is stored in this plugin.
- **One skill, "Awesomate numbers, drafts and dashboards"** (`skills/numbers-drafts-dashboards/`): how Claude should chart your numbers (start from the table list, aggregate in SQL, show the SQL), keep numbers to totals, read customers only on the owner's connection with the customers switch on, read your business details before writing in your name, and keep the owner in charge: a business document, an email, a help desk reply or a booking change goes ahead in chat only on the owner's own check and yes; everything else is approved in the hub.

## Use it

1. Add the plugin from the Claude directory, then open its **Connectors** tab and connect Awesomate. Sign in to the hub and press **Connect**. In Claude Code you can also run:

   ```
   /plugin marketplace add itmooti/awesomate-plugins
   /plugin install awesomate@awesomate
   ```
2. Ask, for example:
   - "Which automations failed this week, and why?"
   - "Is my website up, and what does the site check say?"
   - "What's my AI visibility score, and what should I fix first?"
   - "Build me a dashboard of my leads and website visits by month this year."
   - "Turn our opening hours page into draft FAQ answers for me to check."

You need an Awesomate account (every plan can connect). Dashboards need a Claude plan that has artifacts. Team members connect as themselves once the account owner lets them connect their own AI apps.

The full guide: [Awesomate in Claude and ChatGPT](https://hub.awesomate.ai/docs/mcp/guides/claude-and-chatgpt/).

## Use it in Grok Bot or Grok Build

The same repository is a Grok plugin. Grok reads its own manifest and leaves the Claude files alone:

- **Manifest** (`.cursor-plugin/plugin.json`): the plugin's name, description, logo (`assets/logo.png`), and where its connector and skills are.
- **The Awesomate connector** (`mcp.json`): the same remote MCP server, `https://mcp.awesomate.ai/mcp`. You sign in to the Awesomate hub and choose the business; nothing is installed and no key is stored in this plugin.
- **Chat skills** (`skills-chat/`): how the agent should use each area well, written for a chat connection.
  - `numbers-drafts-dashboards`: charts and dashboards from your numbers, and drafts you approve.
  - `awesomate-business-map`: the seven departments, roles, the customer's path, and placing every automation and agent.
  - `awesomate-business-docs`: writing your 16 business documents with you.
  - `awesomate-hosting`: your websites, domains, uptime, site check and draft posts and pages.
  - `awesomate-seo`: SEO and AI visibility, measured with your own figures.
  - `awesomate-n8n`: what your automations are doing, what failed and why, and the template library.
  - `awesomate-knowledge`: verified answers with sources, adding web pages, FAQ drafts and assistant drafts.
  - `awesomate-email`: email lists, the law, writing in your voice, and drafts you approve.
  - `awesomate-support`: plans, credits, reaching a person at Awesomate, and your own support inbox.

To use it:

1. Add the Awesomate plugin from the Grok plugin marketplace.
2. Connect Awesomate when asked: sign in to the hub and choose the business. You can keep the connection read only.
3. Ask, for example:
   - "Which automations failed this week, and why?"
   - "Is my website up, and what does the site check say?"
   - "Answer this customer question from our Knowledge, with sources."
   - "Draft a blog post about our spring offer and add a task for me to check it."

Nothing needs configuring in the plugin. What the connection may read and change is set by the hub, your plan and your access. You can disconnect at any time in the hub (Settings, Integrations, Every key) or in Grok. Customer email addresses and phone numbers read as [email] and [phone]. From Grok, emails and help desk replies are never sent: a person sends them from the hub. Anything that publishes or switches on is approved by a person in the hub; the one approval made in chat is a business document, by the account owner after their clear yes.

## Use it in ChatGPT

The ChatGPT plugin is built from the same chat skills and connector, in OpenAI's own package layout:

- **Manifest** (`openai/plugin.json`): the listing (name, descriptions, category, links, example prompts, logo) and the countries it is offered in.
- **The Awesomate connector** (`openai/mcp.json`): `https://mcp.awesomate.ai/mcp`, signed in through the Awesomate hub. ChatGPT registers itself with the hub; no key is stored in the plugin.
- **Chat skills**: `skills-chat/`, packed as `skills/`. They are written for Grok Bot today; a ChatGPT edition of the email, support and dashboards skills (ChatGPT may send checked emails, is covered by the customers switch and has the help centre) goes in `openai/skills/<name>/`, which the build packs over the Grok copy, before the plugin is submitted for review.

Build the ZIP to upload with `scripts/build-openai-zip.sh`; it prints the path (`dist/awesomate-chatgpt-<version>.zip`). Bump `version` in `openai/plugin.json` before every upload, because OpenAI refuses a version it has already seen.

## Data

- Your AI app (Claude, ChatGPT, or Grok Bot or Grok Build) sends the connector's tool calls (for example "list my sites" or a SQL query over your numbers) to `mcp.awesomate.ai`, signed in as you. Awesomate answers with your account's data and keeps an audit record of each action. Awesomate never receives your conversation.
- Grok Bot's connection is kept at cursor.com. It sees the business's customers (names and messages from the help desk and bookings) only if the account owner ticks Grok Bot or Cursor separately in the hub; then those also go to cursor.com.
- Claude's connection is kept by Anthropic. It sees the business's customers only while the account owner has the customers switch on for Claude; then those names and messages also go to Anthropic.
- ChatGPT's connection is kept by OpenAI. It sees the business's customers only while the account owner has the customers switch on; then those names and messages also go to OpenAI.
- The numbers are totals only: no table holds a person's name or contact details, and fields marked Sensitive are left out.
- What the connection may read and change is limited by your plan and, for a team member, by their own access. The AI app never sends, approves or deletes on its own. In Claude and ChatGPT (not Grok Bot), the account owner may, on their own connection, approve a business document, send an email after checking its preview, recipients and test copy, send a help desk reply they have read (if their switch allows it), and book, move or cancel a booking. Everything else that publishes, switches on or deletes (FAQ answers, agents, automations, website posts) is approved by a person in the hub.
- You can disconnect at any time in the hub (Settings, Integrations, Every key) or in the AI app.
- This plugin itself runs no code and stores nothing. It holds a connector address and skills written in Markdown.

Privacy policy: https://awesomate.ai/privacy-policy/ . Terms: https://awesomate.ai/terms-of-service/ .

## Support

Email hello@awesomate.ai, or open a support ticket from the Awesomate hub.
