# Workspace schema: where everything goes

Loaded every session. Follow it exactly. If something does not fit, ask; never invent a new top folder.

## Three hard rules

1. Raw files are never edited. They arrive in `inbox/` and get filed by "triage the inbox".
2. One company (entity) per chat and per output. Switching company: ask the user to `/clear` first.
3. Every new or moved file gets a row in `index.md`.

## Where things go

| If it is... | Put it in | Name it |
|---|---|---|
| any new raw file (export, PDF, screenshot) | `inbox/` | as it came |
| a triaged raw file | `data/<entity>/<workflow>/input/YYYY-MM/` | `YYYY-MM-DD-<what>.<ext>` |
| a workflow's result | `data/<entity>/<workflow>/output/YYYY-MM/` | `<workflow>_<entity>_<YYYY-MM>_v01.<ext>` |
| the description of a repeated job | `workflows/<workflow>/SPEC.md` | workflow = verb-noun, e.g. `reconcile-bank` |
| a script for a job | `workflows/<workflow>/scripts/` | |
| fake sample data | `workflows/<workflow>/sample/` | fake only, never real |
| a test case (input + expected result) | `workflows/<workflow>/evals/` | `case-01.md` |
| a skill | `.claude/skills/<workflow>/SKILL.md` | same name as the workflow |
| a how-to or SOP | `knowledge/sops/` | |
| a term or jargon | `knowledge/glossary.md` | one line each |
| facts about one company (systems, accounts, branches, owners) | `knowledge/entities/<entity>/facts.md` | with a `last checked` date |
| Slack channels, Drive folders, people by role | `knowledge/sources.md` | pointers only, no copied content |
| a reusable template (letter, report) | `knowledge/templates/` | |
| a decision | `records/decisions.md` | append: date, decision, why, who |
| a problem or risk | `records/issues.md` | |
| a list of things with status (open items, obligations, contracts, cases, candidates) | `records/<name>.md` | |
| two sources that disagree | `records/reconciliation-log.md` | |
| a one-off analysis, meeting notes, Slack digests | `notes/` | `YYYY-MM-DD-<topic>.md` |
| a draft message or document | `drafts/` | |
| an app built from a job (code, plan, review) | `apps/<job>/` | same name as the job |
| my personal style preference | `me/rules.md` | |
| a correction about how a job is done | that workflow's `SPEC.md` and skill | |
| a correction about one company | that company's `facts.md` | |

## Naming

- Folders, workflows and skills: lowercase-with-dashes. Workflows are verb-noun.
- Entities: the short slugs listed in `AGENTS.md`.
- Dates: `YYYY-MM-DD`, months `YYYY-MM`.
- Outputs are never overwritten: the next run is `_v02`.

## Replacing a file

Never keep two "current" versions. Rename the old one with `-YYYY-MM-DD`, add a first line "Superseded by <new file>", and update `index.md`.

## Workflow status

`idea` → `spec` → `sample works` → `eval passes` → `real cycle` → `app preview`. Set it in each `SPEC.md`.

## What goes into git

Only `AGENTS.md`, `CLAUDE.md`, `_SCHEMA.md`, `GUIDE.md`, `index.md`, `.claude/`, `me/`, `knowledge/`, `workflows/` and the code in `apps/` (never its `.env` files or `node_modules`). Everything else (`inbox/`, `data/`, `records/`, `notes/`, `drafts/`, `log.md`) stays on this laptop.
