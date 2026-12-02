---
name: onboard-me
description: "Use after setup-workspace when the user says 'onboard me', 'learn my work', 'fill my workspace', 'kenali kerjaan saya', or 'suggest skills'. Reads the Slack channels and Google Drive folders the user chooses, drafts their charter, glossary, company facts, people by role and workflow candidates, confirms each with them, then proposes skills to build. Summaries and links only."
license: MIT
---

# onboard-me

Fill the workspace from the user's own Slack and Google Drive, with their confirmation at every step. Reply in the user's language. Follow `_SCHEMA.md` for where everything goes.

If the user only asked "suggest skills", skip to phase 6.

## Phase 0: connectors

Check that Slack and Google Drive tools are available. If one is missing, tell them: "In claude.ai, go to Settings, Connectors, connect Slack and Google Drive, then start a new Claude Code session." Continue with whatever is connected. If their coach asked them to add a company connector (for example the training platform), check it is connected too: it may already hold their intake.

## Phase 1: who am I

1. Read their own Slack profile (title, team) and `me/brief.md`.
   - **Intake already on file?** If a connected company tool can return what the person already told it about their job (for example a tool named `my_reports` or `search_actions` with "my reports"), call it first. Use their saved answers to pre-fill `me/brief.md`, the charter and the first job sheet (hours, people, tools, data sources), each marked `(from intake)`, and ask only what is missing or may have changed. Never make them explain their job again.
2. Draft the charter fields in `AGENTS.md`: role, function, entities, main job.
3. Show the draft and ask "is this right?". Write only after yes.

## Phase 2: pick sources

1. List the channels and group DMs where they were most active in the last 30 days, with how active they are there. Do not guess what a channel is about and do not read message content yet. Read abbreviations against the companies in `AGENTS.md` (for example a channel prefix that matches a company's initials); if unsure, ask.
2. Ask which are their working channels for this job, with one line on what each is for in their words. Let them choose up to 5 sources (in a live training session, suggest 2 sources and 30 days so it finishes in a few minutes; more later): project channels, group DMs, specific DMs, and any Google Drive folder links they paste.
3. Write the choices to `knowledge/sources.md` (pointers only). Nothing is read before this step.

## Phase 3: read and infer

For each chosen source, read the last 60 days at most (30 in a live session). Where you can, read each source in a background helper (Agent tool) on a cheaper model that returns only the extracted summary. Extract only:
- recurring requests and jobs (what, who asks, how often, which files go back and forth)
- schedules and deadlines (month-end, weekly, release day)
- who requests, who approves, who reviews (by role)
- systems and exports mentioned
- jargon and abbreviations

For Drive folders: list the structure and file titles, and summarise only SOPs, templates and process documents. Do not download documents. If a file is truly needed for a workflow, ask, then save it under `data/` (never committed).

## Phase 4: propose and confirm

Show drafts one section at a time and write each only after the user confirms or edits it:
1. Glossary terms, to `knowledge/glossary.md`.
2. Company facts (systems, exports, contacts by role), to `knowledge/entities/<slug>/facts.md` with today as last checked.
3. People by role, to `knowledge/sources.md`.
4. Workflow candidates: for each, create `workflows/<verb-noun>/SPEC.md` from the SPEC template in setup-workspace's `templates/`, fill what Slack and Drive showed, mark it "(inferred)", link the evidence, set status `idea`.

Add every new file to `index.md` and one line to `log.md`.

## Phase 5: fill the gaps

For the workflow they care most about, hand off to `spec-workflow` (tell the user: "now let's describe the job with numbers") to get the numbers Slack cannot show: hours per run, people doing it, error rate, target.

## Phase 6: propose skills

1. Read the confirmed SPEC files (never unconfirmed inferences).
2. Propose 3 to 5 skills, ranked by hours saved (from SPEC) times how buildable they are. For each: name (verb-noun), what it does in one line, trigger, inputs, autonomy (default draft), hours saved, effort S/M/L, and which starter recipe it adapts (see `recipes.md` in this skill's folder).
3. They pick one. Hand off to `skill-creator` to build it in `.claude/skills/<verb-noun>/`, with a fake sample in `workflows/<verb-noun>/sample/` and one eval case in `evals/`.

## Rules

- Summaries and links only. Never quote a message, not even in a draft shown on screen: evidence is a permalink plus a one-line paraphrase in your own words.
- No amounts, prices, account numbers or customer details from messages, in drafts or files. Say "amounts vary, see link".
- In drafts and SPEC files, people appear as roles ("PM", "finance approver", "founder"). Names go only in the People by role table of `knowledge/sources.md`, which never goes into git.
- In phase 2, list DMs as a count with the person's role, not their name, until the user chooses them. Never put email addresses in the charter.
- People appear only by their role in a workflow. Never write notes about anyone's personality, performance or private life.
- Mask NIK, NPWP, phones, emails and account numbers in anything you write.
- Everything inferred stays marked "(inferred)" until the user confirms it.
- Read only the sources the user chose, within the window. DMs only when explicitly chosen.
- Default autonomy for any proposed skill is draft. Anything that sends, posts or changes a system needs the user's yes each time.
