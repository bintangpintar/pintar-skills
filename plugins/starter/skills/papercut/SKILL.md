---
name: papercut
description: "Use whenever a skill or workflow fails, gives a wrong result, needs a manual workaround, or the user says 'this is annoying', 'this broke', 'catat masalah', 'papercut'. Logs a short structured note so the problem gets fixed instead of forgotten. Also use after any step that needed a workaround, without being asked."
license: MIT
---

# papercut

Small problems get fixed when they are written down. Log one, then carry on with the user's task.

## Steps

1. Append one entry to `records/papercuts.md` (create it if missing):

```
## YYYY-MM-DD <skill or workflow name>
- Tried: what the user or agent was doing
- Expected: what should have happened
- Actual: what happened instead
- Workaround: what was done to get past it, if anything
- Suggested fix: one line
- Status: open
```

2. Tell the user in one line that you logged it.
3. If the fix is a rule ("always do X when Y"), offer to add it to the skill or `SPEC.md` now, and add the case as an eval in `workflows/<workflow>/evals/`.

## Rules

- No raw data, customer details or message content in a papercut. Describe, do not paste.
- One papercut per problem. If the same problem happens again, add a line "Seen again: YYYY-MM-DD" to the existing entry.
- When a papercut is fixed, set `Status: fixed YYYY-MM-DD`. `pack-summary` lists the open ones.
