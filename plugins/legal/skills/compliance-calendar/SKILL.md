---
name: compliance-calendar
description: "Use to keep a regulatory obligations tracker complete and its reminders running, and to write the weekly status for the compliance channel."
---

# compliance-calendar

## When to use

- Monthly, quarterly, annual and ad hoc obligations with a PIC each.

## Setup

- Tracker in Google Sheets: obligation, regulation basis, frequency, next due date, PIC Slack ID, status.
- Reminders: Apps Script time trigger + Slack incoming webhook (URL in Script Properties).

## Steps

1. Validate every row; flag rows with no PIC or no due date.
2. Roll recurring items forward when marked done.
3. List items due in 30, 14 and 7 days plus overdue, grouped by PIC.
4. Draft the Slack reminder with PIC tags; post after confirmation (or let the trigger post).
5. When a new regulation lands, propose rows with frequency and due-date logic for approval.
6. Monthly: on-time rate per PIC.

## Rules

- The webhook URL is a secret.

## Never

- Delete obligations. Mark them closed with a reason.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
