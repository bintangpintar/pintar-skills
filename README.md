# pintar-skills

Claude Code skills for people who are not engineers but want to stop doing the same manual work every week: reconciling exports, checking lists against rules, logging chats, chasing people, building weekly reports.

Install the **core** plugin first, then the plugin for your team.

## Install

In Claude Code (VS Code extension or terminal), type:

```
/plugin marketplace add bintangpintar/pintar-skills
/plugin install core@pintar-skills
/plugin install finance@pintar-skills
```

Swap `finance` for your team's plugin. Or from a terminal:

```
claude plugin marketplace add bintangpintar/pintar-skills
claude plugin install core@pintar-skills
claude plugin enable core@pintar-skills
```

If `/plugin` or `claude plugin list` shows a plugin as disabled, enable it (`/plugin enable core@pintar-skills`), then start a new session. Check it worked by asking Claude: "which pintar skills do you have?"

## Plugins

| Plugin | Skills | For |
|---|---|---|
| `core` | `numbers-by-script`, `data-safety`, `write-down-rules`, plus `regex-vs-llm-structured-text`, `safety-guard`, `search-first`, `google-workspace-ops`, `knowledge-ops` | Everyone |
| `finance` | `bank-recon-bulanan`, `rekon-campaign-psak72`, `ekualisasi-pajak` | Finance and tax |
| `verification-cs` | `employer-verify`, `cs-log-and-reply` | Account verification and customer support |
| `hr` | `domino-move-planner`, `tracker-sync`, `cv-screen` | HR ops, HRBP, talent acquisition |
| `marketing-ops` | `social-weekly-tracker`, `review-campaign-quota`, `kv-multi-size` | Marketing, ops, design |
| `engineering` | `release-crash-report`, `release-test-plan`, `qc-regression`, `jira-integration` | Mobile, QA, AI tool builders |
| `data-product` | `bq-request`, `intake-triage`, `ask-the-archive` | Analytics and product |
| `legal` | `audit-to-legal-pack`, `compliance-calendar` | Legal and compliance |

## Start a workspace

1. Download this repo (green **Code** button, then **Download ZIP**) and copy the `workspace-starter` folder somewhere you keep work, for example `Documents/my-workspace`.
2. Open that folder in VS Code and open Claude Code.
3. Fill in `AGENTS.md` and `me/brief.md`, or paste your brief.
4. Put your exports in `projects/<name>/input/` and say what you want done.

The starter's `.claude/settings.json` already points at this marketplace and turns on `core`. It also stops Claude from reading `private/` and from editing your original files in `input/`.

## The three rules every skill follows

1. **Numbers by script.** Counting, totals and matching run in a small script, never in the AI's head. Same input, same output.
2. **Data stays local.** The AI sees column names and a few masked rows. Scripts handle the full files on your laptop.
3. **People send.** Messages to customers, vendors, branches or candidates are drafts. You send them.

## Credits

Skills marked with a footer come from [everything-claude-code](https://github.com/affaan-m/everything-claude-code) by Affaan Mustafa, MIT licensed (see `LICENSE-ECC`), copied at a fixed commit and reviewed before inclusion. Everything else is MIT licensed (see `LICENSE`).
