---
name: review-campaign-quota
description: "Use to plan today's review-campaign schedules and daily quotas from scraping results, or to fix the scraping-to-sheet pipeline."
---

# review-campaign-quota

## When to use

- Daily quota and schedule planning per campaign.

## Setup

- Results sheet (remaining count per keyword or campaign) and a `Campaigns` tab (end date, max daily quota, active flag).
- Apify Schedules (Asia/Jakarta) with incremental inputs and a webhook into Apps Script.

## Steps

1. runway_days = remaining / daily_quota. Suggested quota = remaining / days left, rounded up, capped at the max.
2. Write a 'Settings to enter <date>' tab: campaign, current, new, reason. Only changed rows, in admin-panel order.
3. Flag: runs out early; won't finish; remaining 0 (pause); remaining went up since yesterday (stop and ask).

## Rules

- Read-only on the raw scrape tab.
- Show estimated cost before any full re-scrape.
- Give Windows users PowerShell paths, not bash.

## Never

- Drive the admin panel with a browser bot. A human types until engineering ships an import.
- Store the Apify token in a cell.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
