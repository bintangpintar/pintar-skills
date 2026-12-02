# pintar-skills

A beginner starter for Claude Code, built from well-known open skills. Pick the path that fits you:

1. **Get my own work done.** Set up a clean workspace, think the job through, turn it into a skill. Start here.
2. **Second brain (optional).** A knowledge base that grows as you feed it notes and documents.
3. **Scale to an app (optional).** Turn a working tool into an app your team can use.

## 1. Get my own work done

In Claude Code (VS Code extension or terminal), type:

```text
/plugin marketplace add bintangpintar/pintar-skills
/plugin install starter@pintar-skills
```

If it shows as disabled, type `/plugin enable starter@pintar-skills`, then start a new session. Then, in an empty folder:

1. Say **"set up my workspace"**. You get `inbox/` for raw files, `work/` with one folder per job, `notes/`, `log.md`, your rules and safe settings.
2. Drop a sample file in `inbox/`, describe the job you want to stop doing by hand, and say **"grill me"**. Claude asks round after round of questions, each with a recommended answer, until the steps and rules are clear.
3. Say **"make it a skill"**. `skill-creator` writes the skill with you, tests it and improves it.

Also install Anthropic's document skills to read and create Excel, Word, PowerPoint and PDF:

```text
/plugin marketplace add anthropics/skills
/plugin install document-skills@anthropic-agent-skills
```

### What's in `starter`

| Skill | From | What it does |
|---|---|---|
| `setup-workspace` | this repo | Creates your workspace and safe settings |
| `grill-me` + `grilling` | [Matt Pocock](https://github.com/mattpocock/skills) | Interviews you until the plan is clear |
| `writing-for-agents` | [Matt Pocock](https://github.com/mattpocock/skills) | How to write good skills and AGENTS.md files |
| `skill-creator` | [Anthropic](https://github.com/anthropics/skills) | Creates, tests and improves skills |
| `search-first` | [everything-claude-code](https://github.com/affaan-m/everything-claude-code) | Looks for an existing tool before building one |
| `safety-guard` | everything-claude-code | Asks before destructive commands; can lock writes to one folder |
| `regex-vs-llm-structured-text` | everything-claude-code | Code parses the regular cases, AI only checks the odd ones |
| `knowledge-ops` | everything-claude-code | Organises notes and knowledge |
| `google-workspace-ops` | everything-claude-code | Works across Drive, Docs, Sheets and Slides |

## 2. Second brain (optional)

Based on Andrej Karpathy's [LLM Wiki](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f) idea: you drop sources in, the AI writes and maintains linked wiki pages, and the knowledge compounds.

| Install | What it gives you |
|---|---|
| [claude-obsidian](https://github.com/agricidaniel/claude-obsidian): `/plugin marketplace add agricidaniel/claude-obsidian` then `/plugin install claude-obsidian@agricidaniel-claude-obsidian`, then say "set up wiki" | A full LLM-wiki in an Obsidian vault: ingest, query, lint, canvas. Local-first, no telemetry. Its hooks need `python3` |
| [Obsidian skills](https://github.com/kepano/obsidian-skills): `/plugin marketplace add kepano/obsidian-skills` then `/plugin install obsidian@obsidian-skills` | Official skills for Obsidian Markdown, Bases and Canvas |
| [Obsidian](https://obsidian.md) app (free) | Browse and link your notes visually |

Keep the second brain in its own folder, separate from your work folder.

## 3. Scale to an app (optional)

When a tool works for you and your team wants to use it, it becomes an app with logins and shared data. Start from the official skills:

| Install | What it gives you |
|---|---|
| [Supabase agent skills](https://github.com/supabase/agent-skills): `/plugin marketplace add supabase/agent-skills` | Supabase and Postgres best practices: database, auth, row-level security |
| [Vercel agent skills](https://github.com/vercel-labs/agent-skills): `npx skills add vercel-labs/agent-skills` | Deploy to Vercel, React and web design best practices |

Before a team uses anything that touches customer data, employee data or money, get it reviewed. Inside a company, that means your engineering or platform team.

Not recommended for beginners: installing all of everything-claude-code (300+ skills, agents and hooks) or Matt Pocock's full engineering set. The beginner pieces are already in `starter`.

## The rules your workspace follows

Written into your `AGENTS.md` by `setup-workspace`:

1. **Numbers by script.** Counting, totals and matching run in a small script, never in the AI's head.
2. **Raw stays local.** Raw files go in `inbox/`, are never edited and never committed. The AI sees column names and a few masked rows.
3. **People send.** Messages to customers, vendors or colleagues are drafts. You send them.
4. **Corrections become rules** in `me/rules.md`, so you never explain the same thing twice.

## Credits and licences

See [THIRD_PARTY.md](THIRD_PARTY.md). Third-party skills are copied unchanged at a fixed commit, except the everything-claude-code ones, which carry a source footer.
