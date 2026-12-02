---
name: what-next
description: "Use when the user says 'what's next?', 'what should I do now', 'terus ngapain?', 'aku harus apa', or seems stuck. Checks the workspace state against the missions in GUIDE.md and answers with the single next mission and the exact sentence to type."
license: MIT
---

# what-next

Give one next step, never a list of ten. Reply in the user's language.

## Check in this order, stop at the first that is not done

1. No `AGENTS.md` → "Say: set up my workspace".
2. Charter in `AGENTS.md` still has `{{` placeholders, or `knowledge/sources.md` has no rows → "Say: onboard me".
3. No folder in `workflows/` → "Say: onboard me" (or "spec my workflow" if Slack is not connected).
4. No `SPEC.md` with status `spec` or later → "Say: spec my workflow".
5. No file under `data/*/*/input/` and none in `workflows/*/sample/` → "Drop a fake or masked sample in inbox/, then say: triage the inbox".
6. Files waiting in `inbox/` → "Say: triage the inbox".
7. No skill in `.claude/skills/` matching a workflow → "Say: make it a skill".
8. No workflow at `sample works` → "Run your skill on the sample and tell me what is wrong".
9. No `notes/*pack-summary.md` from today → "Say: pack summary".
10. Week 1: no `evals/` case → "Add a test from a real mistake"; glossary under 10 terms → "Add terms to knowledge/glossary.md"; fewer SPEC files than repeated jobs in the brief → "Say: suggest skills, or spec my workflow for your next job".
11. All done → "Say: lint my workspace, then pick your next workflow".

## Answer format

Two lines: what is done so far (one short phrase), then the next mission and the exact sentence to type. Offer one sentence of why only if they ask.
