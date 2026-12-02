# pintar-skills

A beginner starter kit for Claude Code: set up a clean workspace with a second brain, think your problem through, and create your own skills. Everything here is curated from well-known public skill repos, plus one setup skill.

## Install

In Claude Code (VS Code extension or terminal), type:

```text
/plugin marketplace add bintangpintar/pintar-skills
/plugin install starter@pintar-skills
```

If it shows as disabled, type `/plugin enable starter@pintar-skills`, then start a new session.

## Three steps

1. **Set up.** Open an empty folder in VS Code, open Claude Code and say **"set up my workspace"**. You get a clean folder with your brief, your rules, a second brain (`notes/`, an Obsidian vault) and safe settings.
2. **Get grilled.** Describe the job you want to stop doing by hand and say **"grill me"**. Claude asks round after round of questions, with a recommended answer for each, until your steps and rules are clear.
3. **Make it a skill.** Say **"make it a skill"**. `skill-creator` writes the skill with you, tests it, and improves it.

## What's in `starter`

| Skill | From | What it does |
|---|---|---|
| `setup-workspace` | this repo | Creates your workspace, second brain and safety settings |
| `grill-me` + `grilling` | [Matt Pocock](https://github.com/mattpocock/skills) | Interviews you until your plan is clear |
| `writing-for-agents` | [Matt Pocock](https://github.com/mattpocock/skills) | How to write good skills and AGENTS.md files |
| `skill-creator` | [Anthropic](https://github.com/anthropics/skills) | Creates, tests and improves skills |
| `search-first` | [everything-claude-code](https://github.com/affaan-m/everything-claude-code) | Looks for an existing tool before building one |
| `safety-guard` | everything-claude-code | Asks before destructive commands; can lock writes to one folder |
| `regex-vs-llm-structured-text` | everything-claude-code | Code parses the regular cases, AI only checks the odd ones |
| `knowledge-ops` | everything-claude-code | Organises notes and knowledge |
| `google-workspace-ops` | everything-claude-code | Works across Drive, Docs, Sheets and Slides |

## Also recommended (install from the source)

| Plugin | Install | Why |
|---|---|---|
| Anthropic document skills | `/plugin marketplace add anthropics/skills` then `/plugin install document-skills@anthropic-agent-skills` | Read and create Excel, Word, PowerPoint and PDF |
| Obsidian skills | `/plugin marketplace add kepano/obsidian-skills` then `/plugin install obsidian@obsidian-skills` | Work with your `notes/` vault: Markdown, Bases, Canvas |

`setup-workspace` adds both to your workspace settings, so Claude Code offers them when you open the folder.

Not recommended for beginners: installing all of everything-claude-code (300+ skills, agents and hooks) or Matt Pocock's full engineering set. The useful beginner pieces are already in `starter`.

## The rules your workspace follows

Written into your `AGENTS.md` by `setup-workspace`:

1. **Numbers by script.** Counting, totals and matching run in a small script, never in the AI's head.
2. **Data stays local.** The AI sees column names and a few masked rows. Originals are never edited.
3. **People send.** Messages to customers, vendors or colleagues are drafts. You send them.
4. **Corrections become rules** in `me/rules.md`, so you never explain the same thing twice.

## Examples

[`examples/`](examples/) has finished example skills for common jobs (bank reconciliation, tax equalisation, account verification, CV screening, release testing and more). Reference only: make yours from your own work.

## Credits and licences

See [THIRD_PARTY.md](THIRD_PARTY.md). Third-party skills are copied unchanged at a fixed commit, except the everything-claude-code ones, which carry a source footer.
