---
name: pack-summary
description: "Use when the user says 'show my progress', 'pack summary', 'summarise my workspace', 'show my progress', or a coach asks for a status. Produces a one-page summary of the workspace: missions done, workflows with status and hours, total hours mapped, and what is missing. No raw data."
license: MIT
---

# pack-summary

One page a coach can read in a minute. Reply in the user's language unless asked otherwise.

## Steps

1. Read `AGENTS.md` (charter), `GUIDE.md` (missions), every `workflows/*/SPEC.md`, `index.md` and the last lines of `log.md`. Do not open `inbox/` or `data/`.
2. Write the summary:

```
<Name>, <role>, <function>, entities: <slugs>
Missions: <done>/10  (next: <mission>)

| Workflow | Status | Trigger | People | Hours/week today | Target | Autonomy |
|---|---|---|---|---|---|---|

Total hours per week mapped: <sum>   Target: <sum>   Potential saving: <difference>
Skills built: <list>   Eval cases: <count>
Gaps: <missing fields, inferred items, stale facts>
Open papercuts: <count, top 3 one-liners>
```

3. Mark estimates as estimates. Never include customer, employee or candidate data, amounts from real files, or message content.
4. Save it as `notes/YYYY-MM-DD-pack-summary.md` and show it.
