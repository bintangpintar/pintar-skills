---
name: convert-to-app
description: "Use when the user says 'convert to app', 'make this an app', 'launch an MVP', 'jadikan aplikasi', 'my team needs to use this', or wants other people, a schedule or shared data for a job that already works as a skill. Shows similar products so the user can react instead of writing requirements, proposes the flow and screens, builds on Next.js and Supabase, and deploys live on Vercel through the Vercel and Supabase connectors, with a login for their team and a safety checklist."
license: MIT
---

# convert-to-app

Turn a job that works as a skill into a small live app the user's team can log into. The user is not a product manager: you propose, they react. Reply in their language, in plain words.

Two modes:
- **MVP (default in a training session):** live in about 40 minutes, database filled with the workspace's knowledge and fake samples.
- **Full:** after an MVP is used for a while, with real data in company-owned accounts and a review.

## Step 0: ready?

Read the job sheet (`workflows/<job>/SPEC.md`).
- MVP mode needs status `sample works` or later. Full mode needs `real cycle`.
- If only the user runs it inside Claude and nobody else needs it, say a skill is enough, and stop.

Check the Vercel and Supabase connectors are available. If not: "In claude.ai, Settings, Connectors, connect Vercel and Supabase (free accounts are fine), then start a new session." Stop until they are.

## Step 1: show similar products (search first)

Use `search-first` thinking: never design from a blank page.
1. Search the web for 3 existing products that do this kind of job (for example reconciliation tools, applicant tracking, compliance calendars, request trackers, verification queues). Search with generic words only, never company or customer names.
2. Show each in 2 lines: what it is, the main screen pattern (for example "queue on the left, details on the right, approve button"), and a link.
3. Ask: "Which feels closest to what you need? What would you change?"

## Step 2: propose the flow, the user reacts

From their pick, propose:
1. **Who uses it**, by role, and what each role sees and does.
2. **Screens**, at most 4 for an MVP, each as a small text wireframe:

```
[Queue]  filter: status, company  |  [Detail]  fields...  [Approve] [Send back]
```

3. **The flow** in one line per step, for example "upload, check, review, approve, export".

Ask "Yes, or what should change?" and revise until they say yes. Save the result as `apps/<job>/PLAN.md` (roles, screens, flow, tables with which role can read or change each, what is logged).

## Step 3: design

- If the `ui-ux-pro-max` skill is installed and Python works, use it for a design system for "<the product type> internal SaaS tool".
- Otherwise follow `design-brief.md` in this skill's folder.
Either way: works on a phone (360px), a tablet (768px) and a laptop (1280px), and every screen has loading, empty, error and offline states.

## Step 4: database (Supabase connector)

1. Ask which Supabase organisation to use, then create a project named after the job, region `ap-southeast-1` unless the user says otherwise. Wait until it is ready.
2. Write every change as a migration file in `apps/<job>/supabase/migrations/`, then apply it with the connector. Never change the database by hand.
3. Every table has row-level security on. Add an `allowed_emails` table and an `audit_log` table (who changed what, when).
4. Login: email magic link. Only emails in `allowed_emails`, or the company email domain the user gives, may sign in.

## Step 5: fill it from the workspace

Load into the database what the workspace already knows: rules from the job sheet and skill, glossary terms, company facts, registers in `records/` (open items, obligations, cases), and the fake samples from `workflows/<job>/sample/`.
Never load raw real files from `data/` or `inbox/` in MVP mode: real data needs company-owned accounts and a review first.

## Step 6: build and deploy (Vercel connector)

1. Write the Next.js app in `apps/<job>/` (App Router, Tailwind; shadcn components where useful). Reuse the job's scripts and rules.
2. Only the Supabase URL and the public anon key go to the browser, as environment variables set in the Vercel project. Never put the service-role key in browser code, files in git, or chat.
3. Create the Vercel project and deploy the files with the connector; Vercel builds it, nothing to install locally. Check the build logs; fix and redeploy until it is live.
4. Give the user the live link and test the login with them.

## Step 7: share with the team

Ask for the teammates' work emails, add them to `allowed_emails`, and draft a short message for the user to send: the link, what the app does, how to log in. The free email sender only sends a few login emails per hour, so invite at most 5 people at first.

## Step 8: safety checklist and next round

Write `apps/<job>/REVIEW.md`, one line each, with how it is met:
1. Login on every page and server action.
2. Row-level security on every table, tested by logging in as a second user.
3. Audit log for every change.
4. IDs, never names, phones, ID numbers or amounts, in logs and error messages.
5. Inputs checked on the server.
6. Timeouts and clear errors on outside calls.
7. Saving twice does not create two records.
8. Loading, empty, error and offline states on every screen; works at 360px.
9. Database changes only as migration files.
10. No secrets in git, chat or browser code.
11. Storage buckets private.
12. MVP data only: knowledge and fake samples.

Write `apps/<job>/BACKLOG.md`: what the testers asked for, ranked, for the next session. Update the job sheet: status `app preview`, and the Integration section.

## Rules

- `.env` files, keys and `node_modules` never go into git.
- Vercel's free Hobby plan is for personal, non-commercial use: fine for a training MVP; anything the team keeps using moves to a company Vercel team. Say this when handing over.
- Real company data, a custom domain, or more users: only after the app moves to company-owned Vercel and Supabase accounts and someone from engineering or the platform team reviews `REVIEW.md`.
- Keep the MVP small: one job, at most 4 screens.
