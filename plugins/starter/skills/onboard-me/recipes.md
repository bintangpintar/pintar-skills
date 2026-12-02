# Starter skill recipes

Proposals adapt one of these patterns to the user's confirmed workflow. Each skill keeps the default autonomy of draft.

| Recipe | What it does | Typical inputs | Output |
|---|---|---|---|
| catch-me-up | What I missed in my chosen channels and DMs: decisions, requests for me, deadlines | `knowledge/sources.md` | summary in `notes/`, links to threads |
| reconcile-two-sources | Match two lists by key and amount, flag exceptions with reasons | two exports in `data/<entity>/<workflow>/input/` | exceptions file + open items in `records/` |
| check-against-rules | Score each item green, amber or red against a written rule list, with reasons | a list of items + `knowledge/` rules | scored list; a human makes the final call |
| chase-list | Who still owes what; draft a reminder per person | a register in `records/` | drafts in `drafts/`; the user sends |
| weekly-report | Pull this week's numbers and updates into the standard report | exports, sheets, chosen channels | report draft in `drafts/` |
| request-intake | Log each request, spot duplicates, draft a clarifying question | chosen channels or DMs | rows in `records/requests.md` |
| draft-from-template | Turn notes or findings into a standard document | notes + `knowledge/templates/` | document draft in `drafts/` |

Rules for every recipe:
- Counting and matching run in a script in `workflows/<workflow>/scripts/`.
- Outputs follow the naming in `_SCHEMA.md`: get the path from the `outpath` helper in `.claude/tools/`, never hard-code `_v01`.
- Every built skill gets a fake sample and one eval case before its status becomes `sample works`.
