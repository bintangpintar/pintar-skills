---
name: setup-workspace
description: "Use when someone is starting out: 'set up my workspace', 'siapkan workspace', 'help me get started', or when the current folder has no AGENTS.md. Creates a clean personal workspace with a second brain (Obsidian vault), data-safety settings and the recommended skills, then hands off to grill-me and skill-creator."
---

# setup-workspace

Set up a beginner's personal workspace in about 10 minutes. Explain each step in one plain sentence. Reply in the user's language.

## Steps

1. **Ask 4 things, one message:** their name and team; the one job they most want to stop doing by hand; Windows or Mac; where to put the workspace (default: a folder named `my-workspace` in Documents). If the current folder is empty and they are already in it, offer to use it.
2. **Create the folders** with one mkdir: `me/`, `notes/`, `notes/daily/`, `notes/decisions/`, `reference/`, `projects/`, `private/`, `.claude/`. Leave `private/` empty.
3. **Copy the templates word for word.** They are in the `templates/` folder inside this skill's base directory (the path shown when this skill loaded). Read each file and write it unchanged, only replacing `{{NAME_TEAM}}`, `{{PROBLEM}}` and `{{OS}}` with their answers. Do not write your own version, shorten or reword them: the data rules in `AGENTS.md` matter.
   - `templates/AGENTS.md` to `AGENTS.md`
   - `templates/CLAUDE.md` to `CLAUDE.md`
   - `templates/settings.json` to `.claude/settings.json`
   - `templates/brief.md` to `me/brief.md`, `templates/rules.md` to `me/rules.md`

   Then check: `AGENTS.md` must contain the heading `## Data rules (always)`. If it doesn't, copy it again.
4. **Ask for their brief.** If they have a written brief, paste it into `me/brief.md`. If not, leave the questions there for later.
5. **Second brain.** Create `notes/index.md` with a short welcome and links to `[[daily]]` and `[[decisions]]`. Explain: "notes/ is your second brain. Write meeting notes and decisions here; I read them so you never have to explain twice." Suggest installing the free Obsidian app (https://obsidian.md) and opening `notes/` as a vault, optional.
6. **Add a `.gitignore`** containing `private/`, `projects/*/input/`, `.DS_Store`. If they want version history, run `git init` locally. Tell them: never push this folder to a public GitHub repo.
7. **Recommended skills.** The settings file already lists them. Tell them to type these in Claude Code, one by one, then start a new session:
   ```
   /plugin marketplace add bintangpintar/pintar-skills
   /plugin install starter@pintar-skills
   /plugin marketplace add anthropics/skills
   /plugin install document-skills@anthropic-agent-skills
   /plugin marketplace add kepano/obsidian-skills
   /plugin install obsidian@obsidian-skills
   ```
   If a plugin shows as disabled, `/plugin enable <name>`.
8. **Show what was made** as a short tree, and explain each folder in one line.
9. **Hand off.** Say: "Next, tell me about the job you want to automate and say 'grill me'. When we agree on how it works, say 'make it a skill' and I'll use skill-creator to write it with you."

## Rules

- Never overwrite an existing `AGENTS.md`, `CLAUDE.md` or `.claude/settings.json`. If one exists, show the difference and ask.
- Do not put real company or personal data anywhere during setup.
- Use paths that work on their OS (PowerShell paths on Windows).
