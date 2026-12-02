---
name: prepare-integration
description: "Use when the user asks 'what do I need to connect this?', 'how do I make this automatic?', 'prepare integration', 'butuh apa untuk connect', or when a workflow's SPEC.md has an Integration level above 0. Checks which connectors are already live, lists what is missing, and drafts the request message to whoever grants it."
license: MIT
---

# prepare-integration

Move one workflow from local files to a live connection, safely. Reply in the user's language.

## Steps

1. **Pick the workflow** and read the Integration section of its `SPEC.md`.
2. **Check what is live.** List the tools available in this session (connectors and MCP servers) and match them to what the workflow needs. Say plainly what already works.
3. **List what is missing**, as a checklist per item: what it is, why the workflow needs it, who usually grants it (the user's manager, IT, a workspace admin, a data owner, engineering), and the cost if any.
4. **Draft one request message per owner** in `drafts/`, short and specific: what access, for which workflow, read-only or write, and the data it touches. The user sends it.
5. **Keys and tokens.** If a key is needed, tell the user to put it in a `.env` file at the workspace root (git ignores it) and show the variable name to use. If the user pastes a key into the chat, stop, tell them to revoke it and create a new one, and do not repeat it.
6. **Update** the Integration table in `SPEC.md` (status of each request) and add a line to `log.md`.

## Levels

- 0 local files: works today, nothing to prepare.
- 1 existing connector: connect it once in claude.ai Settings, Connectors (or the company's MCP server), then start a new session.
- 2 API key or app: needs an account with a spend cap and a key in `.env`.
- 3 engineering: needs an export, API or import built by engineering. Draft the ticket text; meanwhile the workflow runs on manual exports.

## Rules

- Prefer read-only access. Ask for write access only when the workflow's autonomy needs it, and never more than the workflow uses.
- Never put keys in `SPEC.md`, skills, scripts, chat or git.
