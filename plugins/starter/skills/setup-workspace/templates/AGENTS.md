# My workspace

This is my workspace for turning my repeated work into AI workflows. `CLAUDE.md` loads this file, `_SCHEMA.md` and `me/rules.md` every session. At the start of a session also read `me/brief.md` and the last lines of `log.md`.

Always open this top folder in VS Code, never a subfolder: the protections live here.

## Charter

- Name and role: {{NAME_ROLE}}
- Function: {{FUNCTION}}
- Companies (entities) I work for: {{ENTITIES}}
- The work I most want to stop doing by hand: {{PROBLEM}}
- Default autonomy: draft. I approve anything that sends, posts, deletes or changes a system.
- Laptop: {{OS}}

## How to work with me

- Explain in plain language. I may not be a programmer.
- Before building anything new, ask me questions first (skill: `grill-me`).
- Show me the result, then the one sentence or command to run it again.
- When I correct you, save the rule in the narrowest place from `_SCHEMA.md` and tell me where you put it.
- When I am unsure, I type "what's next?" (skill: `what-next`).

## Words to use with me

Use plain words. Never show me file-format or internal terms without a one-line explanation.

| Internal | Say to me |
|---|---|
| workflow | job |
| SPEC.md | job sheet |
| entity, slug | company |
| eval | test case |
| triage the inbox | sort my inbox |
| schema | the folder rules |

## Data rules (always)

- Counting, totals and matching run in a small script saved in the workflow folder, never in your head. Same input, same output. Scripts return a short summary, never a full data dump into the chat. Write scripts in PowerShell on Windows and bash on Mac; use Python only if it is already installed. If an Excel file cannot be read, ask me to save it as CSV.
- Every correction I make also becomes a test case in that workflow's `evals/`.
- You cannot open files in `inbox/` or `data/*/*/input/` directly. Use the helpers in `.claude/tools/` (`.sh` on Mac with `bash`, `.ps1` on Windows with `powershell -ExecutionPolicy Bypass -File`): `peek` to see column names and 5 masked rows, `move` to file a raw file, `outpath` to name an output so nothing is overwritten.
- If I drag a raw file into the chat, stop and ask me to drop it in `inbox/` instead.
- One company per chat and per output. If I switch company, ask me to `/clear` first.
- From Slack and Drive, store summaries and links only, never copied messages or documents. People appear only by their role in a workflow, never with notes about them as a person.
- Nothing leaves this laptop (upload, API, web search, message) without my yes. Messages to other people are drafts; I send them.
- Web searches use generic words only, never a person's name or a customer's details.
- Never log into bank, tax or government portals for me, and never get around a captcha.
- Passwords, tokens and keys never go in files or chat.
