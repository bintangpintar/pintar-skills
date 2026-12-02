---
name: convert-to-app
description: "Use when the user says 'convert to app', 'make this an app', 'jadikan aplikasi', 'my team needs to use this', or wants other people, a schedule or shared data for a job that already works as a skill. Checks the job is ready, plans the app with the user, builds it on Next.js, Supabase and Vercel with a safety checklist, and deploys a preview with fake data only. Production and real data always go through a human review."
license: MIT
---

# convert-to-app

Turn a job that already works as a skill into a small app other people can use. Reply in the user's language and use plain words.

## Step 0: is an app the right answer?

Read the job sheet (`workflows/<job>/SPEC.md`). Stop and explain why if any of these is true:
- Status is not `eval passes` or later, or there has been no real run yet. Say: "Make it work as a skill first, then we turn it into an app."
- Only the user runs it, inside Claude, with no schedule. Say: "A skill is enough here; an app adds work without adding value."

An app makes sense when people who do not use Claude need it, several people share the same data, or it must run on a schedule.

## Step 1: questions (one round at a time, recommended answer for each)

1. Who uses it, and which roles (for example requester, checker, approver)?
2. What each role may see and change.
3. Does it hold personal data (names, phone numbers, ID numbers, CVs, addresses) or money? This decides the review level.
4. Which steps need someone's approval before they take effect?
5. Volume: how many records per day, how many users.
6. Where the data comes from (uploaded files, a connector, typed in) and where results go.

## Step 2: plan

Write `apps/<job>/PLAN.md` and show it before building:
- data tables and their columns, with which role can read or change each
- screens, each with its loading, empty, error and offline state
- how people log in
- which outside services it calls, with timeouts
- what is logged (who changed what, when)

Build only after the user confirms the plan.

## Step 3: accounts

- Prototype with fake data: the user's own Vercel and Supabase accounts are fine.
- Real company data: only in company-owned Vercel and Supabase accounts. Say this plainly, and do not connect real data to personal accounts.
- Use the official Supabase agent skills and Vercel agent skills if installed (see the pintar-skills README, "Scale to an app").

## Step 4: build

Next.js app in `apps/<job>/`, Supabase for login and data, Vercel for hosting. Reuse the job's scripts and rules from `workflows/<job>/`. Database changes are migration files in the repository, never made by hand in a dashboard.

## Step 5: safety checklist

Write `apps/<job>/REVIEW.md` with each item, how it is met, and where in the code. Do not deploy until every item is met or explicitly marked "not applicable, because ...".

1. Every page and every server action requires login.
2. Every table has row-level security on; every query returns only what that user may see. Test it by logging in as a second user.
3. Who changed what is recorded for every change to data, approvals and money.
4. Logs and error messages contain IDs, never names, phone numbers, ID numbers or amounts.
5. Every input is checked on the server, not only in the browser.
6. Every call to an outside service has a timeout, a retry and a clear error for the user.
7. Saving twice does not create two records (a double click, a retry).
8. Every screen has loading, empty, error and offline states.
9. Database changes are migration files; nothing was changed by hand.
10. Secrets live in the hosting provider's environment settings. No key in git, chat or browser code; server-only keys are never exposed to the browser.
11. Storage buckets are private unless the user explicitly needs public files.
12. Only fake data in the preview.

## Step 6: preview

Deploy a Vercel preview (not production) with fake data. Share the link with one or two testers the user names. Collect what confused them as papercuts.

## Step 7: hand over for review

Production deployment and real data are not done by this skill. Give the user `PLAN.md`, `REVIEW.md` and the preview link, and draft a short message asking their engineering or platform team to review. Update the job sheet: status `app preview`, and the Integration section.

## Rules

- `.env` files, keys and `node_modules` never go into git.
- Never deploy to production, never point the app at real data, never make a storage bucket public without the user's explicit yes and a completed review.
- Keep the first version small: one job, the fewest screens that work.
