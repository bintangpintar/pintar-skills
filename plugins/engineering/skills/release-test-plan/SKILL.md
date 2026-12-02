---
name: release-test-plan
description: "Use on a new fix version or sprint to turn the release's tickets into a risk-ranked scenario sheet and automate the stable scenarios."
---

# release-test-plan

## When to use

- Weekly release testing with little written documentation.

## Setup

- Atlassian Rovo MCP: `claude mcp add --transport http atlassian https://mcp.atlassian.com/v2/mcp`.
- Playwright MCP and Test Agents (`npx playwright init-agents --loop=claude`); Maestro MCP (`claude mcp add maestro -- maestro mcp`).
- Scenario library in `qa/scenarios/`.

## Steps

1. Pull the release's tickets and linked PRDs.
2. Write scenarios per ticket (happy, edge, negative, regression neighbours) in a fixed table: ID, ticket, steps, expected, priority, automatable.
3. Rank by risk: money flows, auth, anything touched by 3+ tickets.
4. Reuse library scenarios before writing new ones.
5. Automate web scenarios with Playwright and app scenarios with Maestro; produce a manual checklist sized to about one day.
6. Append results and new scenarios to the library.

## Rules

- Staging and test accounts only.

## Never

- Run tests against production or real customer accounts.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
