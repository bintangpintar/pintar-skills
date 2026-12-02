# Third-party skills

| Skill | Source | Commit | Licence |
|---|---|---|---|
| skill-creator | https://github.com/anthropics/skills | `6e83444ffacecd38b93d1be8381967de84a427f6` | Apache-2.0 (LICENSE.txt in the skill folder) |
| grill-me, grilling, writing-for-agents | https://github.com/mattpocock/skills | `fe3b143d813e0d9f0b22531e4e4c5f239745d643` | MIT (LICENSE-mattpocock) |
| brainstorming, writing-plans, executing-plans, systematic-debugging, verification-before-completion, dispatching-parallel-agents | https://github.com/obra/superpowers | `22f0b463e7a5e579904dd6211a520321035526f7` | MIT (LICENSE-superpowers) |
| search-first, safety-guard, regex-vs-llm-structured-text, knowledge-ops, google-workspace-ops | https://github.com/affaan-m/everything-claude-code | `4adeee6732a12d1540f49a4d50a38ce8c97f9a53` | MIT (LICENSE-ECC) |

Copied unchanged except a source footer added to the everything-claude-code skills. To update, re-copy from the source at a newer commit and review the diff before pushing.

Notes:
- The superpowers skills mention other superpowers skills that are not included here (git worktrees, test-driven development, code review). Those steps are optional; install the full superpowers plugin to get them. Its session-start hook is deliberately not included.
- `grill-me` uses the Claude Code field `disable-model-invocation`, which the agentskills.io validator does not list. All other skills pass `skills-ref validate`.
