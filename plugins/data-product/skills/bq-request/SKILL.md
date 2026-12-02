---
name: bq-request
description: "Use on any data request to BigQuery: read the written metric definitions first, show the query for review, and enforce the personal-data gate."
---

# bq-request

## When to use

- Ad hoc data pulls and simple analysis for other teams.

## Setup

- `metrics.md`: metric name, definition, source table, exact columns, filters, known traps.
- BigQuery MCP (official) or MCP Toolbox for Databases (https://github.com/googleapis/mcp-toolbox), read-only roles, personal-data datasets excluded.

## Steps

1. Read metrics.md. If the request uses an undefined metric, stop and ask for a definition, then add it.
2. Inspect table schemas before writing SQL. Never guess columns.
3. Draft SQL with comments mapping each column to its glossary entry.
4. Dry run (bytes scanned), then run read-only.
5. Deliver result, query and a two-line caveat. Log the request for reuse.

## Rules

- Personal-data gate: if the query selects names, phones, NIK, addresses or account numbers, return aggregates only unless the owner approves in chat.

## Never

- Run write queries.
- Grant yourself access to new datasets.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
