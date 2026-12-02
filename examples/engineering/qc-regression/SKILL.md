---
name: qc-regression
description: "Use when ops changes a rule for an AI QC tool: update the prompt, re-run the golden set, and show what changed before deploying."
---

# qc-regression

## When to use

- Any requirement change to an LLM-based checker.

## Setup

- promptfoo (https://github.com/promptfoo/promptfoo): `npx promptfoo@latest init`, cases in `evals/<tool>/cases.yaml`.

## Steps

1. Restate the ops change as testable rules.
2. Add 3 to 5 golden cases per rule (pass and fail).
3. Run old and new prompts side by side with `promptfoo eval`.
4. Report cases that flipped, which flips were intended, and regressions on old rules.
5. After deploy, spot-check 20 recent production decisions.

## Rules

- Block deploy on old-rule regressions unless the owner signs off.
- Mask personal data in every saved case.

## Never

- Deploy a prompt change without running the golden set.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
