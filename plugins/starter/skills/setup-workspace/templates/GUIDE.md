# Guide: what to do after setup

Not sure what to do? Type **what's next?** and Claude tells you the next mission and the exact sentence to type.

When Claude asks "allow?" to save a skill or change settings, click allow: those folders are protected on purpose.

## While Claude works

| While Claude is... | You do |
|---|---|
| setting up | open this guide; check Slack and Google Drive show as connected in claude.ai Settings, Connectors |
| reading your Slack | write down the hours, volume and people for your main job: they go into the SPEC next |
| building your skill | write 3 rules you check in your head and 1 mistake you have seen: they become `me/rules.md` and your first test |
| running the skill | open the "Confirm with your team" list in your SPEC, tick what you know, message your manager the rest |

Two Claude tabs save time: in VS Code open a second Claude Code session in the same folder. Tab 1 runs "onboard me" (reads Slack), tab 2 runs "start the simulation" (works on your practice pack).

## Day 1 (about 60 minutes)

| # | Mission | Type this | Done when |
|---|---|---|---|
| 1 | Set up | "set up my workspace" | the folders exist and the charter in `AGENTS.md` is filled |
| 2 | Let Claude learn your work | "onboard me" | you picked your Slack channels and Drive folders, confirmed the drafts, and picked one proposed skill |
| 3 | Put numbers on it | "spec my workflow" | the workflow's `SPEC.md` has every field, including hours, volume and people |
| 4 | Sample data | drop a fake or masked file in `inbox/`, then "triage the inbox" | the file is filed under `data/<company>/<workflow>/input/` |
| 5 | Make it work | "make it a skill", then run it on the sample and fix what is wrong | status in `SPEC.md` is `sample works` |
| 6 | Show it | "pack summary" | you have a one-page summary |

## Week 1

| # | Mission | Done when |
|---|---|---|
| 7 | Run it on one real cycle | the output was used for real; `SPEC.md` has the time it took |
| 8 | Add a test from a real mistake | `workflows/<workflow>/evals/` has a case; the correction is saved as a rule |
| 9 | Knowledge basics | `knowledge/glossary.md` has at least 10 terms; each company's `facts.md` has systems, owners and a last-checked date |
| 10 | Map all your other repeated jobs | every repeated job has a `SPEC.md` with at least name, trigger and hours ("suggest skills" helps) |

## Later

A second workflow, records (open items, decisions), more Slack and Drive sources, schedules. Run "lint my workspace" once a week to keep it tidy.
