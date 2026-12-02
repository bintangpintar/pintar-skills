# pintar-skills

A beginner starter for Claude Code, built from well-known open skills. Pick the path that fits you:

1. **Get my own work done.** Set up a clean workspace, think the job through, turn it into a skill. Start here.
2. **Second brain (optional).** A knowledge base that grows as you feed it notes and documents.
3. **Scale to an app (optional).** Turn a working tool into an app your team can use.

## 1. Get my own work done

**Fastest way:** open an empty folder in VS Code (for example `C:\work\your-name` or `~/work/your-name`, never OneDrive or iCloud), open Claude Code and say:

> Set me up from github.com/bintangpintar/pintar-skills, follow BOOTSTRAP.md

Watch the folders and files appear in the Explorer. Nothing to install: the helpers use PowerShell on Windows and bash on Mac. While you answer a few questions, helpers look through your Slack and Drive in the background (names and titles only). Your laptop files are never scanned unless you ask.

Prefer the plugin? `/plugin marketplace add bintangpintar/pintar-skills`, then `/plugin install starter@pintar-skills`, then say "set up my workspace".

After setup:

1. **"onboard me"**: reads the Slack channels and Drive folders you choose, drafts your charter, glossary, company facts and workflows with you, and suggests your first skill.
2. **"describe my job"**: puts numbers on the job (hours, volume, people).
3. **"sort my inbox"**, then **"make it a skill"**.
4. **"what's next?"** at any time. `GUIDE.md` in your workspace lists every mission and what to do while Claude works.

Have a practice pack from your coach? Say **"start the simulation"** to rehearse on fake data shaped like your real job, with planted traps and a score.

### What's in `starter`

| Skill | From | What it does |
|---|---|---|
| `setup-workspace` | this repo | Workspace, schema, protections |
| `onboard-me` | this repo | Learns your work from Slack and Drive, proposes skills |
| `spec-workflow` | this repo | Fills a workflow spec with real numbers |
| `triage-inbox` | this repo | Files raw files safely, with your OK |
| `start-simulation` | this repo | Rehearsal on a practice pack, with a score |
| `prepare-integration` | this repo | What you need to connect a workflow, and who to ask |
| `convert-to-app` | this repo | Shows similar products, proposes the flow, builds a small app (Next.js, Supabase) and deploys it live on Vercel through the connectors, with a team login and a safety checklist |
| `what-next` · `lint-workspace` · `pack-summary` · `papercut` | this repo | Next step, tidiness and skill-quality check, one-page progress, log problems so they get fixed |
| `brainstorming` · `writing-plans` · `executing-plans` · `systematic-debugging` · `verification-before-completion` · `dispatching-parallel-agents` | [superpowers](https://github.com/obra/superpowers) | Think it through, plan, execute, debug, check before calling it done, run helpers in parallel |
| `grill-me` + `grilling` · `writing-for-agents` | [Matt Pocock](https://github.com/mattpocock/skills) | Interviews you until the plan is clear; how to write good skills |
| `skill-creator` | [Anthropic](https://github.com/anthropics/skills) | Creates, tests and improves skills |
| `search-first` · `safety-guard` · `regex-vs-llm-structured-text` · `knowledge-ops` · `google-workspace-ops` | [everything-claude-code](https://github.com/affaan-m/everything-claude-code) | Look before building, guard destructive commands, parse text cheaply, organise notes, work across Google files |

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

Say **"convert to app"** once a job works as a skill: it shows you similar products, proposes the screens and flow for you to react to, then builds and deploys a live app on Vercel and Supabase (through their connectors, nothing to install) with a team login, your workspace knowledge and fake data. Optional for richer design: [ui-ux-pro-max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) (needs Python). Before a team uses anything that touches customer data, employee data or money, get it reviewed. Inside a company, that means your engineering or platform team.

Not recommended for beginners: installing all of everything-claude-code (300+ skills, agents and hooks) or Matt Pocock's full engineering set. The beginner pieces are already in `starter`.

## The rules your workspace follows

Enforced by settings (Claude cannot open raw files) and an allow-list `.gitignore` (only the charter, schema, knowledge, workflows and skills reach git).


Written into your `AGENTS.md` by `setup-workspace`:

1. **Numbers by script.** Counting, totals and matching run in a small script, never in the AI's head.
2. **Raw stays local.** Raw files go in `inbox/`, are never edited and never committed. The AI sees column names and a few masked rows.
3. **People send.** Messages to customers, vendors or colleagues are drafts. You send them.
4. **Corrections become rules** in `me/rules.md`, so you never explain the same thing twice.

## Credits and licences

See [THIRD_PARTY.md](THIRD_PARTY.md). Third-party skills are copied unchanged at a fixed commit, except the everything-claude-code ones, which carry a source footer.
