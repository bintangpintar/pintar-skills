---
name: data-safety
description: "Use on any task that touches company, customer, employee, candidate or financial data: exports, chats, CVs, statements, tax files. Keeps originals safe and personal data out of the conversation."
---

# data-safety

## When to use

- Opening any export, statement, chat log, CV or tracker.
- Before sending, uploading or posting anything outside the laptop.

## Setup

- Originals go in an `input/` folder and are read-only. Work products go in `output/`.
- Optional hard guard: add a deny rule in `.claude/settings.json` for real input folders (see the workspace starter).

## Steps

1. Look at structure first: column names, row counts, 5 rows at most.
2. Mask identifiers whenever they appear in the conversation: NIK, NPWP, phone, bank account, email. Keep the last 4 characters only.
3. Let scripts handle full files locally (see `numbers-by-script`).
4. Before anything leaves the laptop (upload, API, web search, message), say what data goes where and wait for a yes.

## Rules

- Web searches use generic terms only. Never put a person's name, NIK, phone or a customer's details in a search.
- Third-party tools (SaaS, scrapers, n8n cloud, AI APIs) only with the user's explicit OK, and only the minimum fields.
- Messages to customers, vendors, branches or candidates are drafts. The person sends them.
- Credentials (passwords, OTPs, API keys, certificate passphrases) never go into files, chat or scripts. Use environment variables or the tool's own secret store.

## Never

- Log into bank portals, tax portals or government sites on the user's behalf.
- Get around a captcha.
- Automate WhatsApp through unofficial tools.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
