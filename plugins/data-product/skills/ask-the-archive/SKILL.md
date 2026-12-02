---
name: ask-the-archive
description: "Use on 'what did we decide about X' to answer from Jira and Confluence history with a citation for every claim."
---

# ask-the-archive

## When to use

- Searching old decisions, specs and tickets.

## Setup

- Atlassian Rovo MCP: `claude mcp add --transport http atlassian https://mcp.atlassian.com/v2/mcp`.

## Steps

1. Rewrite the question into 2 or 3 searches (feature names, old code names, Indonesian and English terms).
2. Search Confluence and Jira, newest first, then widen the date range.
3. Open the top 5 to 8 hits; read decision sections and comments.
4. Answer: decision, date, who, with a link per claim. Flag conflicts and say which is newer.

## Rules

- If nothing is found, say so and list the searches tried.

## Never

- Answer from memory without a source.

Also follow the `numbers-by-script` and `data-safety` skills from the core plugin.
