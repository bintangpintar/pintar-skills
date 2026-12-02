---
name: write-down-rules
description: "Use when the user corrects you, explains how they decide something, or says 'always' or 'never'. Turns rules that live in someone's head into a file the AI reads every time."
---

# write-down-rules

## When to use

- The user says your result is wrong and explains why.
- The user describes a judgement call ('if X then I usually...').
- Before starting a task in a project that has a `rules.md`.

## Setup

- Personal rules: `me/rules.md`. Project rules: `projects/<name>/rules.md`.

## Steps

1. Read the relevant `rules.md` before doing the task.
2. When a correction comes in, restate it as one testable rule: condition, then action, then an example.
3. Ask one question if the rule is ambiguous (thresholds, exceptions).
4. Append it to `rules.md` with today's date. Never delete old rules; mark them replaced instead.
5. Re-run the task with the new rule and show what changed.

## Rules

- One rule per line. Plain language. Include the number if there is one.
- If two rules conflict, stop and ask which wins.

## Never

- Change a rule without telling the user.
- Store personal data inside rules (use made-up examples).

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
