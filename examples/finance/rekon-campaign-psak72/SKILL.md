---
name: rekon-campaign-psak72
description: "Use on 'rekon campaign', 'unbilled revenue', 'cek PKS', or when Finance and Marketing campaign exports are dropped in. Matches revenue and cost per campaign and proposes PSAK 72 unbilled revenue."
---

# rekon-campaign-psak72

## When to use

- Monthly campaign revenue vs cost reconciliation across divisions.

## Setup

- `input/YYYY-MM/` holds the original exports (read-only). Results go to `output/YYYY-MM/`.
- `reference/campaign_map.csv`: finance name, marketing name, campaign id, confirmed by, date.
- `reference/pks_register.xlsx`: campaign or partner, PKS number, start, end.

## Steps

1. Normalise names: lower-case, strip year, quarter and separators, standardise city abbreviations. Keep the original names beside them.
2. Match: campaign_map exact first; fuzzy 90+ proposed; 75 to 89 shown side by side for the user to confirm; below 75 unmatched.
3. Per campaign, compare revenue and cost. Flag differences above the user's threshold.
4. Propose unbilled revenue only where a PKS exists, the service was delivered in the period, and no invoice exists. Show the basis per line.
5. Write: Matched, Selisih, Unmatched Finance, Unmatched Marketing, Usulan Unbilled, Tanpa PKS.

## Rules

- Unbilled revenue is a proposal for review, never a journal.
- Campaigns with no PKS or an expired PKS go to 'Tanpa PKS' and get no unbilled proposal.
- Only confirmed pairs are added to campaign_map.csv.

## Never

- Edit the source exports.
- Post anything to the ERP.
- Show contract values beyond the line being discussed.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
