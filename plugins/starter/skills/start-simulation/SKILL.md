---
name: start-simulation
description: "Use when the user says 'start the simulation', 'load my practice pack', 'start simulation <function>', 'mulai simulasi', or gives a path to a practice pack or simulation folder. Loads a practice pack (their prepared brief, workflow spec and fake data) into the workspace, coaches them through triage, spec, skill building and a run, then scores which planted traps their skill caught."
license: MIT
---

# start-simulation

A safe rehearsal on fake data before real work. Reply in the user's language.

## A practice pack contains

`me/brief.md`, `knowledge/entities/<slug>/facts.md`, `workflows/<workflow>/SPEC.md`, `workflows/<workflow>/sample/` (fake files), `workflows/<workflow>/evals/expected.md` (traps and the right answers, hidden from the user until scoring) and `SIMULATION.md` (the scenario).

## Steps

1. **Find the practice pack.** Ask for the folder path (or a zip to extract). Check it has `SIMULATION.md`.
2. **Load it.** Copy the practice pack into the workspace, keeping its paths. Never overwrite an existing file: if one exists, show the difference and ask. Add every file to `index.md` and a line to `log.md`.
3. **Stage the inbox.** Ask the user to copy the files from `workflows/<workflow>/sample/` into `inbox/` in the VS Code Explorer (Claude cannot write into `inbox/` by design), so they practise triage.
4. **Show the scenario** from `SIMULATION.md` in 3 lines: the job, the files, what "done" means. Do not reveal the traps.
5. **Coach through the loop**, one step at a time, waiting for the user each time:
   1. "Say: triage the inbox."
   2. "Read the SPEC I pre-filled from your brief. Say: spec my workflow, to correct it." Remind them of the "Confirm with your team" list.
   3. "Say: make it a skill."
   4. "Run your skill on the files." Its output goes to `data/<entity>/<workflow>/output/`.
6. **Score.** Read `evals/expected.md` and compare with the output. Show a table: trap, caught or missed, what the skill did. Give the score (for example 4 of 6).
7. **Turn misses into rules.** For each miss, ask what rule would have caught it, add it to the skill and the SPEC, and offer to run again.
8. **Close.** Set the SPEC status to `sample works` if all traps are caught. Tell them the homework: the "Confirm with your team" list, then one real cycle.

## Rules

- practice pack data is fake. If a sample looks like real personal data, stop and tell the user.
- Keep `evals/expected.md` hidden until step 6, so the score is honest.
