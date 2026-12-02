---
name: setup-workspace
description: "Use when someone is starting out: 'set up my workspace', 'siapkan workspace', 'help me get started', or when the current folder has no AGENTS.md. Creates a clean personal workspace for getting their own work done: an inbox for raw files, one folder per job, a log, their rules and safe settings. Then hands off to grill-me and skill-creator."
---

# setup-workspace

Set up a beginner's personal workspace in about 10 minutes. Explain each step in one plain sentence. Reply in the user's language.

## Steps

1. **Ask 4 things, one message:** their name and team; the one job they most want to stop doing by hand; Windows or Mac; where to put the workspace (default: a folder named `my-workspace` in Documents). If the current folder is empty and they are already in it, offer to use it.
2. **Create the folders** with one mkdir: `me/`, `inbox/`, `work/`, `notes/`, `.claude/`.
3. **Copy the templates word for word.** They are in the `templates/` folder inside this skill's base directory (the path shown when this skill loaded). Read each file and write it unchanged, only replacing `{{NAME_TEAM}}`, `{{PROBLEM}}` and `{{OS}}` with their answers. Do not write your own version, shorten or reword them: the data rules in `AGENTS.md` matter.
   - `templates/AGENTS.md` to `AGENTS.md`
   - `templates/CLAUDE.md` to `CLAUDE.md`
   - `templates/settings.json` to `.claude/settings.json`
   - `templates/brief.md` to `me/brief.md`, `templates/rules.md` to `me/rules.md`
   - `templates/log.md` to `log.md`
   - `templates/gitignore` to `.gitignore`

   Then check: `AGENTS.md` must contain the heading `## Data rules (always)`. If it doesn't, copy it again.
4. **Ask for their brief.** If they have a written brief, paste it into `me/brief.md`. If not, leave the questions there for later.
5. **Version history (optional).** If they want it, run `git init` locally. Tell them: never push this folder to a public GitHub repo.
6. **Recommended skills.** The settings file already lists them. Tell them to type these in Claude Code, then start a new session:
   ```text
   /plugin marketplace add bintangpintar/pintar-skills
   /plugin install starter@pintar-skills
   /plugin marketplace add anthropics/skills
   /plugin install document-skills@anthropic-agent-skills
   ```
   If a plugin shows as disabled, `/plugin enable <name>`.
7. **Show what was made** as a short tree, one line per folder. Add one line to `log.md`: today's date, "workspace created".
8. **Hand off.** Say: "Next, drop a sample file in `inbox/`, tell me about the job you want to automate and say 'grill me'. When we agree on how it works, say 'make it a skill' and I'll use skill-creator to write it with you."
9. **Mention the two optional paths in one line each:** a full second brain (see the pintar-skills README, "Second brain") and turning a tool into an app for your team (README, "Scale to an app").

## Rules

- Never overwrite an existing `AGENTS.md`, `CLAUDE.md` or `.gitignore`. If one exists, show the difference and ask.
- If `.claude/settings.json` already exists (installing a plugin with project scope creates one), merge the template into it: keep every existing key and plugin, add `permissions` and `extraKnownMarketplaces`. Claude Code asks permission before writing this file: tell the user in one line to click allow, because it protects their raw files.
- Do not put real company or personal data anywhere during setup.
- Use paths that work on their OS (PowerShell paths on Windows).
