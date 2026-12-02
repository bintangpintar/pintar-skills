---
name: triage-inbox
description: "Use when the user says 'sort my inbox', 'triage the inbox', 'file my inbox', 'rapikan inbox', or drops files in inbox/. Proposes where each raw file goes (company, workflow, month, dated name), waits for the user's OK, then moves the files and records them in index.md."
license: MIT
---

# triage-inbox

File raw files from `inbox/` into `data/<entity>/<workflow>/input/YYYY-MM/` with the user's confirmation. Reply in the user's language.

## Steps

1. **List the files** in `inbox/` by name, size and date only (for example `ls -la inbox`). You cannot read their contents with the Read tool, by design.
2. **Peek only if needed.** Run the `peek` helper on it (Mac: `bash .claude/tools/peek.sh inbox/<file>`, Windows: `powershell -ExecutionPolicy Bypass -File .claude\tools\peek.ps1 inbox\<file>`): column names and 5 masked rows of a CSV. For other formats, judge from the name and ask the user. Never print more.
3. **Propose a plan** as a table: file, company (entity slug from `AGENTS.md`), workflow (from `workflows/`), month, new name `YYYY-MM-DD-<what>.<ext>`. If a file fits no workflow, propose `idea` status for a new workflow or leave it in `inbox/`. If the company is unclear, ask: never guess the entity.
4. **Wait for the user's OK.** Apply only what they approve.
5. **Move** each approved file with the `move` helper: `bash .claude/tools/move.sh inbox/<file> data/<entity>/<workflow>/input/<YYYY-MM> <new-name>` on Mac, `move.ps1` with the same three arguments on Windows. Plain `mv` and `cp` are blocked on raw folders by design. The tool refuses to overwrite.
6. **Record** each moved file in `index.md` and add one line to `log.md`.

## Rules

- One company per file. A file that mixes companies stays in `inbox/` and you tell the user.
- Raw files are never opened for editing, never pasted into chat and never committed.
- Keep `inbox/` empty between runs.
