---
name: bank-recon-bulanan
description: "Use on 'rekon bank', 'rekonsiliasi bank-in', or when a bank statement and an ERP export land in the month folder. Matches bank-in lines to ERP entries and works out the branch from the transfer note."
---

# bank-recon-bulanan

## When to use

- Month-end bank-in reconciliation against ERP, loan outstanding or inventory exports.

## Setup

- `input/YYYY-MM/` holds the original exports (read-only). Results go to `output/YYYY-MM/`.
- `reference/branch_aliases.csv`: every way a branch shows up in transfer notes, mapped to the branch code. The user maintains it.
- First run: confirm the column mapping and save `mapping.json`.

## Tools that help

- pandas + RapidFuzz (Python), or PowerShell if Python is not installed.
- Excel MCP (https://github.com/sbroenne/mcp-server-excel, Windows + desktop Excel) to write into the user's own workbook.

## Steps

1. Normalise: amounts to integer rupiah (strip 'Rp', thousand dots, CR/DB suffix), dates to ISO, notes trimmed and upper-cased.
2. Match in order: exact amount + same date; exact amount within ±3 days; branch from the note via fuzzy match against branch aliases (85+ auto, 70 to 84 'cek manual', below 70 unmatched).
3. Flag (never auto-accept) one bank-in that equals the sum of several ERP lines for the same branch.
4. Write one workbook: Matched, Perlu Cek, Unmatched Bank, Unmatched ERP, Ringkasan per Cabang (count, total, selisih).
5. Draft a short chase message per branch with a difference: date, amount in bank, amount in ERP, difference.

## Rules

- Every confirmed alias goes back into `branch_aliases.csv` so next month matches more on its own.
- Footer with run date and input file names, for audit.

## Never

- Log into or automate the bank portal.
- Show account numbers beyond the last 4 digits.
- Send chase messages. The user sends them.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
