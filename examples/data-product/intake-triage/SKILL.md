---
name: intake-triage
description: "Use to sweep new product requests from Slack and meeting notes into the backlog sheet: dedupe by meaning and draft clarifying questions."
---

# intake-triage

## When to use

- Requests arrive in DMs, group chats and meetings and get lost or duplicated.

## Setup

- Slack MCP (official, admin-approved) and the Google Sheets connector.
- `last_run.txt` with the last processed timestamp.

## Steps

1. Collect messages since the last run from DMs and listed channels, plus any meeting-notes doc given.
2. Extract: who asked, the problem in their words, link, date.
3. Compare to existing backlog rows by meaning. Mark duplicate (with row link), merge-into, or new.
4. Draft one clarifying question for unclear items.
5. Append new rows in the sheet's exact columns; add '+1 from X' to duplicates.
6. Summarise: N new, N duplicates, N need clarification.

## Rules

- Keep raw message text out of the sheet; summarise.

## Never

- Send the clarifying questions. Draft only.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
