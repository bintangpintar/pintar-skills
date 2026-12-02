# Design brief: internal SaaS tool

Use when no design system is given. Calm, clear, built for people who use it every day.

## Layout

- Laptop (1280px): left sidebar with the 3 to 5 main sections, page title and one primary action at the top right, content below.
- Tablet (768px): sidebar collapses to icons.
- Phone (360px): sidebar becomes a bottom bar or a menu button; tables become stacked cards; the primary action stays reachable with a thumb.

## Patterns by job type

| Job type | Main screen | Detail |
|---|---|---|
| Check or approve items (verification, QC, screening) | queue with status filter and counts | detail panel with the evidence, the rule results and Approve / Send back / Reject |
| Match two sources (reconciliation) | summary cards (matched, unmatched, differences) above an exceptions table | the two source rows side by side, with the difference highlighted |
| Track things with dates (obligations, contracts, vacancies) | list sorted by due date, overdue first, with owner | timeline of changes and reminders |
| Intake requests | inbox of new requests with duplicates grouped | request, requester, status, linked items |
| Weekly report | the latest report with key numbers and their change | history by week |

## Visual

- One accent colour, neutral greys, white or near-white background; dark mode optional.
- System or Inter font, 14 to 16px body, clear headings.
- Tables: sticky header, right-aligned numbers, status as small coloured labels with text (never colour alone).
- Every number shows its unit and period.

## States (every screen)

- Loading: skeleton rows, not a spinner on a blank page.
- Empty: one sentence on why it is empty and the next action.
- Error: what went wrong in plain words and what to do; nothing technical.
- Offline: a notice; no silent failures.

## Accessibility

- Contrast at least 4.5:1 for text.
- Every button and field has a visible label; focus is visible.
- Tap targets at least 44px on phones.
