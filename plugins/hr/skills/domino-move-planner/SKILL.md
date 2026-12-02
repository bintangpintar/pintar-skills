---
name: domino-move-planner
description: "Use on 'rotation', 'domino move', 'commute check', 'who can move to branch X'. Builds a home-to-branch travel matrix locally and proposes move chains under a max-commute rule."
---

# domino-move-planner

## When to use

- A branch opens, a rotation or promotion is considered, or staff need to be rebalanced.

## Setup

- `data/private/` (gitignored): homes with coordinates, branches, headcount. Outputs in `out/`.
- Default routing engine: local OSRM in Docker with an OpenStreetMap extract per island (https://github.com/Project-OSRM/osrm-backend).
- Solver: scipy linear_sum_assignment, then Google OR-Tools CP-SAT for extra rules (https://github.com/google/or-tools).

## Steps

1. Geocode each address once; from then on use employee ID + coordinates only.
2. Build the travel matrix locally. Use a traffic-aware paid API only for the final shortlist, and only after asking.
3. Treat the max commute as a hard limit. Add 'stay put' as a zero-cost option.
4. Solve. Write each chain out explicitly with old and new commute and the change.
5. Flag anyone whose commute gets worse by more than the user's limit and any chain longer than 3 moves.
6. Draft one proposal per approving manager.

## Rules

- Nothing is sent without the user's explicit yes.
- If a paid API is used, send coordinates only, never names or IDs.

## Never

- Print, paste or log home addresses. Show the district at most.
- Put employee personal data in files outside `data/private/`.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
