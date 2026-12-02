---
name: spec-workflow
description: "Use when the user says 'describe my job', 'spec my workflow', 'put numbers on this job', 'add a workflow', or when a workflow's SPEC.md is missing fields. Interviews the user in short rounds to fill every field of workflows/<name>/SPEC.md, including hours, volume and people, so the job can be automated and measured."
license: MIT
---

# spec-workflow

Fill one workflow's `SPEC.md` completely, with the user's real numbers. Reply in the user's language.

## Steps

1. **Pick the workflow.** If several exist, list them with their status and ask which one. If none exists, ask for the job in one sentence and create `workflows/<verb-noun>/` with `SPEC.md` from the setup-workspace `templates/SPEC.md`.
2. **Read what is already there**, including anything marked "(inferred)".
3. **Interview in rounds.** Each round asks at most 4 numbered questions, each with your recommended answer from what you already know, worded so "yes" accepts it. Rounds:
   1. What it produces, for whom, trigger, frequency.
   2. Volume per run, hours per run, people doing it, hours per week in total.
   3. Inputs, outputs, approver, error rate or pain today.
   4. Steps today, in order, and the rules or judgement at each step.
   5. Autonomy target (suggest, draft, act with approval) and target hours.
   6. Exposure: who uses the output, who could start it themselves without the user, what a person still has to do, how many hours would disappear, and the target form.
4. **Confirm inferred items.** Ask about each "(inferred)" value and remove the mark once confirmed.
5. **Write `SPEC.md`.** Numbers the user cannot give become "unknown, estimate: ..." with their best guess. Set status to `spec` only when every field in the table has a value or an estimate.
6. **Update** `index.md` and add one line to `log.md`.
7. **Close** with: "Next: drop a fake or masked sample file in the inbox folder and say 'sort my inbox', or say 'make it a skill'."

## Rules

- Never invent a number. Ask, or record the user's estimate as an estimate.
- Keep rules in the user's words.
- No real personal data in examples.
