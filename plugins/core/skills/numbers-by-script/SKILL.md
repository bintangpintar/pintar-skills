---
name: numbers-by-script
description: "Use whenever the task counts, totals, matches, reconciles, dedupes or compares rows from files (CSV, Excel, exports). Forces the work into a small script instead of doing math in the conversation."
---

# numbers-by-script

## When to use

- Any reconciliation, matching, totals, duplicates or 'how many' question over a file.
- Any task where the same input must give the same output next month.

## Setup

- Files live in the project folder. Excel files: read with a library if one is available; otherwise ask the user to save the sheet as CSV.
- Windows without Python: use PowerShell (`Import-Csv`, `Group-Object`, `Measure-Object`). With Python: pandas + RapidFuzz.
- Save every script inside the project (for example `scripts/recon.py` or `scripts/recon.ps1`) so it can be re-run.

## Steps

1. Print the column names and row count of each input file. Do not print the rows.
2. Confirm with the user which columns mean what. Save that mapping in a small file next to the script.
3. Write the script. It must print: rows read per file, rows matched, rows unmatched, and the totals per group.
4. Run it. Show the summary and at most 10 sample rows, masked.
5. Write the full result to a new file in the output folder (CSV or Excel). Never overwrite inputs.
6. Tell the user the exact command to run it again next time.

## Rules

- Never compute totals, counts or matches in your head, even for small files. Run code.
- Fuzzy matches are proposals: show the score and let the user confirm. Save confirmed pairs to a reference file so next run matches exactly.
- Same input, same output. If the result changes between runs, stop and find out why.
- When a column is missing or renamed, stop and say which one. Do not guess.

## Never

- Paste whole files into the chat.
- Invent a number you could not compute.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
