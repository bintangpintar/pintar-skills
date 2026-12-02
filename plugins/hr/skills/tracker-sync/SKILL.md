---
name: tracker-sync
description: "Use on 'log approved move', 'update trackers', 'effective date today', 'check trackers'. Moves approved staff changes into several Google Sheets trackers with a dry run first."
---

# tracker-sync

## When to use

- An approved staff move needs to land in several trackers.
- Daily check for mismatches between trackers.

## Setup

- A `staging` tab for approved moves, each with the link to the approval message.
- A script (gspread + pandas) with a `--dry-run` flag, using a service account shared on the trackers only.

## Steps

1. Read approved moves from staging.
2. Dry run: show the diff per tracker (sheet, row, old value, new value).
3. Wait for an explicit yes, then apply.
4. On the effective date, move rows only for moves with status approved. Skip and flag rows with no employee ID or no date.
5. Daily: list cross-tracker mismatches, duplicates, and past-dated rows not yet moved.
6. Append every applied change to `logs/applied_YYYY-MM-DD.csv` (who, what, when, approver).

## Rules

- Match people on employee ID, never name.
- Read-only by default.

## Never

- Read or touch pay or salary columns or tabs. If a tracker has one, stop and say so.
- Write without a dry run and a yes.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
