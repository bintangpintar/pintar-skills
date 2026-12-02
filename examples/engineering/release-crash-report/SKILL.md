---
name: release-crash-report
description: "Use after each weekly mobile release to pull top crashes from Crashlytics, Sentry, Play vitals and App Store Connect, merge duplicates and draft messages to owners."
---

# release-crash-report

## When to use

- Post-release stability check across several crash sources.

## Setup

- Sentry MCP: `claude mcp add --transport http sentry https://mcp.sentry.dev/mcp/<org>/<project>` (own login).
- Firebase MCP: `claude mcp add firebase -- npx -y firebase-tools@latest mcp --only crashlytics`.
- Scripts for Play Developer Reporting API (service account invited by a Play admin) and App Store Connect API (Team key from an admin).

## Steps

1. Ask for version and build per platform and the time window.
2. Pull Crashlytics, Sentry, Play vitals, then App Store diagnostics.
3. Normalise each crash: source, signature (top 3 app frames), affected users, events, first-seen version.
4. Merge across sources by the top in-app frame; keep every source link.
5. Flag new-in-release crashes and 2x jumps. Rank by affected users; top 10 with an owner guess from git blame.
6. Save a dated markdown snapshot for next week's comparison.

## Rules

- Draft one Slack message per owner; post only after OK.

## Never

- Include user IDs or emails from traces in any message.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
