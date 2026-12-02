---
name: setup-workspace
description: "Use when someone is starting out: 'set up my workspace', 'siapkan workspace', 'help me get started', or when the current folder has no AGENTS.md. Creates a personal workspace laid out like an agent for their function: charter, schema, knowledge, workflows, and protected folders for raw data. Then hands off to onboard-me."
license: MIT
---

# setup-workspace

Set up a beginner's workspace in about 10 minutes. Explain each step in one plain sentence. Reply in the user's language.

## Steps

1. **Ask in one message, using this wording** (translate if they write in another language). Detect Windows or Mac yourself instead of asking. If the current folder is empty and safe (step 2), use it as the workspace instead of asking where.

   > 1. **Your name and role?** For example: "Rina, Finance Accounting".
   > 2. **Which team are you in?** Finance, tax, legal or compliance, HR, talent acquisition, operations or customer service, marketing, engineering or QA, data or product, or other.
   > 3. **Which companies do you do this work for?** List all of them if you work for more than one. I keep each company's files in its own folder so they never get mixed.
   > 4. **Which one task do you most want to stop doing by hand?** One sentence is enough, for example "matching the bank statement with the ERP every month".
   > 5. **Do you want an undo history?** (recommended: yes) Every time your rules or skills change, a snapshot is saved, so you can go back if something breaks. It stays on this laptop and is never uploaded.

   Turn their company names into short slugs yourself (lowercase, no spaces, not a part of another slug) and show them.
2. **Refuse cloud-synced locations.** If the path contains `OneDrive`, `iCloud`, `Mobile Documents`, `Dropbox`, `Google Drive` or `CloudStorage`, or is inside Documents or Desktop, say in one line that raw files would be copied to the cloud, and suggest the default. Do not continue until the path is safe.
3. **Check the tools.** Nothing needs installing: the helpers use PowerShell on Windows and bash on Mac, both built in. Run `git --version`; if git is missing, skip version history (step 7).
4. **Create the folders** in one command: `.claude/tools/`, `me/`, `knowledge/sops/`, `knowledge/templates/`, `knowledge/entities/<slug>/` for each entity, `workflows/`, `.claude/skills/`, `inbox/`, `data/`, `records/`, `notes/`, `drafts/`.
5. **Copy the templates word for word** from the `templates/` folder in this skill's base directory (the path shown when this skill loaded). Read each file and write it unchanged, only filling the `{{...}}` placeholders. Do not reword or shorten them.
   - `AGENTS.md`, `CLAUDE.md`, `_SCHEMA.md`, `GUIDE.md`, `index.md` (fill `{{DATE}}`), `log.md` to the root
   - `gitignore` to `.gitignore`
   - `settings.json` to `.claude/settings.json`
   - `brief.md` and `rules.md` to `me/`
   - `sources.md` and `glossary.md` to `knowledge/`
   - `facts.md` to `knowledge/entities/<slug>/facts.md` for each entity
   - everything in `tools/` to `.claude/tools/` (`peek`, `move`, `outpath`, each as `.sh` for Mac and `.ps1` for Windows): the only way to look at, file and name raw data
   - Keep `SPEC.md` as the template for later: do not create a workflow yet.

   Then check: `AGENTS.md` contains `## Data rules (always)` and `CLAUDE.md` imports `_SCHEMA.md`. If not, copy again.
6. **Settings.** If `.claude/settings.json` already exists (installing a plugin with project scope creates one), merge: keep every existing key and plugin, add `permissions` and `extraKnownMarketplaces`. Claude Code asks permission before writing this file: tell the user to click allow, because it protects their raw files.
7. **Undo history (git), if they said yes to question 5.** Run `git init`. Before the first commit, create a throwaway file in `inbox/`, `data/`, `records/`, `notes/` and `drafts/`, run `git status --porcelain`, and confirm none of them appear. Delete the throwaway files, then commit. If any appeared, fix `.gitignore` first. Never push this folder to a public repository.
8. **Log it.** Add to `log.md`: today's date, "workspace created".
9. **Hand off.** Show the tree in one short block, then say: "Next, say 'onboard me'. I will read the Slack channels and Drive folders you choose, learn your work, fill this workspace with you and suggest your first skill. Type 'what's next?' whenever you are unsure."

## Parallel helpers (to save time)

Right after step 1 is answered, launch these with the Agent tool, in the background and on a cheaper, faster model where you can choose one. They only scout and report back; only you talk to the user, and nothing they find is written until the user confirms it. Keep interviewing and building while they run.

1. **Slack scout:** read the user's own Slack profile and list the 10 channels and group DMs where they were most active in the last 30 days, with a one-line guess per channel. DMs as a count and the other person's role, no names. No message content.
2. **Drive scout:** search the user's Google Drive and Sheets for recent files that match their main job (titles, links, last modified). No file contents.
3. **Laptop scout:** list files in the user's Downloads, Documents and Desktop modified in the last 90 days whose names match their main job or companies. Names, sizes and dates only. Never open them. Also report any folder or zip in Downloads that contains a `SIMULATION.md` (a coach's practice pack).
4. **Practice pack:** the laptop scout also looks in Downloads for a folder or zip containing `SIMULATION.md` (a practice pack from their coach). If it finds one, ask: "I found a practice pack from your coach. Load it now?" On yes, load it with the `start-simulation` steps 1 and 2. If none is found, never mention practice packs.

When they report back:
- Keep the Slack and Drive lists for `onboard-me`.
- Show the laptop list and ask which files to bring in. **Copy, never move**: the user's original files stay where they are. Copy approved files into `inbox/`, then suggest "triage the inbox".
- Ask which connectors this job really needs. Connect only those: every connected tool costs tokens on every message.

If a connector is missing, the matching helper reports "not connected" and you continue without it.

## Rules

- Never overwrite an existing `AGENTS.md`, `CLAUDE.md`, `_SCHEMA.md` or `.gitignore`. If one exists, show the difference and ask.
- Do not put real company or personal data anywhere during setup.
- Use paths that work on their OS.
