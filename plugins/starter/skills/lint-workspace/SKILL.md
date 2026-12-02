---
name: lint-workspace
description: "Use when the user says 'tidy my workspace', 'lint my workspace', 'check my workspace', 'rapikan workspace', or once a week. Checks the workspace against _SCHEMA.md and reports problems. Read-only: it fixes nothing without the user's OK."
license: MIT
---

# lint-workspace

Report what is out of place. Change nothing until the user approves a fix. Reply in the user's language.

## Checks

1. **Not in the index:** files in `knowledge/`, `workflows/`, `records/`, `data/`, `notes/` with no row in `index.md`; rows in `index.md` whose file no longer exists.
2. **Wrong place:** files that break the table in `_SCHEMA.md` (for example a raw export in `notes/`, an output outside `data/<entity>/<workflow>/output/`, a new top-level folder).
3. **Names:** dated files without `YYYY-MM-DD`, outputs without `<workflow>_<entity>_<YYYY-MM>_vNN`, workflows not in verb-noun form, a workflow folder without a matching skill or the reverse.
4. **Two current versions:** files like `-v2`, `final`, `copy` or dated duplicates of the same thing without a "Superseded by" line.
5. **Mixed companies:** an output folder or file whose name mentions a different entity than its path.
6. **Stale facts:** `knowledge/entities/*/facts.md` with `Last checked` older than 90 days.
7. **Incomplete specs:** `SPEC.md` files with empty fields, leftover "(inferred)" marks, or a status that does not match (for example `sample works` with no file in `sample/`).
8. **Git leaks:** if git is on, run `git status --porcelain` and flag anything under `inbox/`, `data/`, `records/`, `notes/` or `drafts/`.
9. **Inbox:** files left in `inbox/` for more than 7 days.
10. **Skill quality** (only the user's own skills; ignore the kit skills listed in `.claude/kit.md`):
    - steps numbered, one objective each
    - every step that runs something says how to check it worked before the next step
    - an error table: what can go wrong and what to do
    - "try again" alone is not a recovery step
    - under 500 lines; shorter is better, since more words can make results worse
11. **Spec and skill in sync:** a skill whose `SPEC.md` changed after the skill did, or that has never been rerun since a model change. Suggest regenerating the skill from the SPEC and rerunning its `evals/`.
12. **Open papercuts** in `records/papercuts.md` older than 14 days.

## Output

A numbered list grouped by check, each with the path and the fix you suggest. End with "Fix these? (all / numbers / none)". Apply only what is approved, then log it in `log.md`.
