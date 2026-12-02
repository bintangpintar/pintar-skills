---
name: ekualisasi-pajak
description: "Use on 'ekualisasi', 'rekon PPN/PPh', 'bupot belum ada', or when a GL export and Coretax downloads are dropped in. Matches GL to tax invoices and withholding slips and classifies every difference."
---

# ekualisasi-pajak

## When to use

- Monthly PPN and PPh equalisation per entity.

## Setup

- `input/YYYY-MM/<entity>/`: GL export, Coretax faktur masukan / keluaran, bupot files. One entity per run.
- `reference/coa_tax_map.csv`: GL account to tax type (PPN masukan, PPN keluaran, PPh 21/23/4(2)/26).

## Steps

1. Clean: NPWP digits only and validated (15 legacy flagged, 16 current, NITKU 22); faktur numbers digits only; amounts as numbers ('1.234.567,00').
2. Match: NPWP + faktur/bupot number; then NPWP + DPP within Rp1; then same NPWP + DPP in masa ±1 (timing); then fuzzy vendor name 85+ (user confirms).
3. Classify every difference: Pembulatan, Timing, Slip belum ada, Tidak di GL, Selisih nilai. Totals per class and per tax type.
4. Chase list per vendor for 'Slip belum ada' with a polite Indonesian email or WhatsApp draft.
5. Fill the user's working-paper template.

## Rules

- Entities with incomplete Coretax data are marked 'data terbatas', not reported as missing.
- Mask NPWP to the last 4 digits in the conversation.

## Never

- Open, log into or automate Coretax or DJP sites.
- Store passwords, certificate passphrases or EFIN anywhere in the workspace.
- File anything.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
