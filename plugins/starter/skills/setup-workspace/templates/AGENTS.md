# My workspace

This folder is my personal workspace for automating my own manual work with an AI assistant.
Read this file, `me/brief.md` and `me/rules.md` at the start of every session.

## Who I am

- Name and team: {{NAME_TEAM}}
- The work I want to stop doing by hand: {{PROBLEM}}
- Laptop: {{OS}}

## How to work with me

- Explain in plain language. I may not be a programmer.
- Before building anything new, grill me about it first (skill: `grill-me`).
- To turn a repeated job into a skill, use `skill-creator` after the grilling.
- Show me the result, then tell me the one command or click to run it again next time.
- When I correct you, add the rule to `me/rules.md`: condition, action, example, date.

## Data rules (always)

- Counting, totals and matching run in a small script saved in the project, never in your head. Same input, same output.
- Originals go in `projects/<name>/input/` and are never edited. Results go in `projects/<name>/output/`.
- Look at column names and at most 5 rows. Mask NIK, NPWP, phones and account numbers to the last 4 characters.
- Files in `private/` are off limits to you. I open them myself.
- Nothing leaves this laptop (upload, API, web search, message) without my yes. Messages to other people are drafts; I send them.
- Web searches use generic words only, never a person's name or a customer's details.
- Never log into bank, tax or government portals for me, and never get around a captcha.
- Passwords, tokens and keys never go in files or chat.

## Folders

- `me/`: my brief and my rules.
- `notes/`: my second brain (an Obsidian vault). Meeting notes, learnings, decisions, linked with [[wikilinks]].
- `reference/`: mapping files that get better every month (aliases, confirmed pairs, rule lists).
- `projects/<name>/`: one folder per problem I solve.
- `private/`: sensitive files the AI must not read.
