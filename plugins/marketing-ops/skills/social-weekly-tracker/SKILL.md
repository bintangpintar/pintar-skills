---
name: social-weekly-tracker
description: "Use to run, fix or extend a weekly sheet of TikTok keyword ranks and Instagram/TikTok account stats."
---

# social-weekly-tracker

## When to use

- Weekly search-rank and account-stats tracking that a non-coding team must be able to maintain.

## Setup

- One Google Sheet with `Keywords` and `Accounts` tabs the team edits, plus a results tab.
- Apify actors: tiktok-scraper (https://apify.com/clockworks/tiktok-scraper), tiktok-profile-scraper, instagram-profile-scraper. Apify MCP: `claude mcp add apify https://mcp.apify.com -t http`.
- Own Instagram insights: Instagram Graph API with a 60-day token, refreshed by an Apps Script time trigger.

## Steps

1. Read keywords and accounts from the tabs, never hardcode them.
2. Rank = position of the brand handle in the top 10 results; 99 if absent.
3. Append one row per keyword and account per ISO week with a source column (apify, ig_api, manual).
4. Flag ranks that moved 5+ places and accounts that lost followers.
5. Looker Studio has no API for chart values: read KPIs from the source behind each chart.

## Rules

- Show the estimated Apify cost before a new or bigger run; keep a monthly cap.
- Run the scraper beside the manual check for 2 weeks before dropping the manual one.
- Comment Apps Script for non-coders and add a 'Run now' menu.

## Never

- Put tokens in cells or git. Use Script Properties or .env.
- Overwrite past weeks.
- Run more than 200 results per keyword.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
