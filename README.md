# pintar-skills

Claude Code skills for people who are not engineers but want to stop doing the same manual work every week: reconciling exports, checking lists against rules, logging chats, chasing people, building weekly reports.

You install one plugin, `core`. Then you make **your own** skill for your own work: Claude interviews you, writes it in your words, and tests it on sample data.

## Install

In Claude Code (VS Code extension or terminal), type:

```
/plugin marketplace add bintangpintar/pintar-skills
/plugin install core@pintar-skills
```

Or from a terminal:

```
claude plugin marketplace add bintangpintar/pintar-skills
claude plugin install core@pintar-skills
claude plugin enable core@pintar-skills
```

If the plugin shows as disabled, enable it (`/plugin enable core@pintar-skills`) and start a new session. Check it worked by asking Claude: "which pintar skills do you have?"

## Make your skill

Open your workspace in Claude Code and say: **"make my skill"**.

The `make-my-skill` skill will:

1. Ask which one job you want the AI to do.
2. Interview you, one question at a time: data sources, steps, your rules and numbers, exceptions, what "done" looks like, what it must never do.
3. Read it back to you until it's right.
4. Write the skill to `.claude/skills/<name>/SKILL.md` in your workspace.
5. Make fake sample data with your columns and your tricky cases.
6. Run it, ask what's wrong, and fix it until the result matches how you work.

## What's in `core`

| Skill | What it does |
|---|---|
| `make-my-skill` | Turns your repeated work into your own skill, tested on sample data |
| `numbers-by-script` | Counting, totals and matching run in a small script, never in the AI's head |
| `data-safety` | Originals stay read-only, personal data is masked, nothing leaves without your yes |
| `write-down-rules` | Every correction you make becomes a rule in `me/rules.md` |
| `regex-vs-llm-structured-text` | Code parses the regular cases, AI only checks the odd ones |
| `safety-guard` | Asks before destructive commands; can lock writes to one folder |
| `search-first` | Looks for an existing tool before building one |
| `google-workspace-ops` | Works across Drive, Docs, Sheets and Slides |
| `knowledge-ops` | Organises notes and knowledge across files |

## Examples

[`examples/`](examples/) has finished example skills for common jobs (bank reconciliation, tax equalisation, account verification, CV screening, release testing and more). They are for reference, not for installing: your rules are different.

## Start a workspace

1. Download this repo (green **Code** button, then **Download ZIP**) and copy the `workspace-starter` folder somewhere you keep work, for example `Documents/my-workspace`.
2. Open that folder in VS Code and open Claude Code.
3. Fill in `AGENTS.md` and `me/brief.md`, or paste your brief.
4. Say "make my skill".

The starter's `.claude/settings.json` already points at this marketplace and turns on `core`. It also stops Claude from reading `private/` and from editing your original files in `input/`.

## The three rules every skill follows

1. **Numbers by script.** Counting, totals and matching run in a small script, never in the AI's head. Same input, same output.
2. **Data stays local.** The AI sees column names and a few masked rows. Scripts handle the full files on your laptop.
3. **People send.** Messages to customers, vendors, branches or candidates are drafts. You send them.

## Credits

Skills with a footer come from [everything-claude-code](https://github.com/affaan-m/everything-claude-code) by Affaan Mustafa, MIT licensed (see `LICENSE-ECC`), copied at a fixed commit and reviewed before inclusion. Everything else is MIT licensed (see `LICENSE`).
