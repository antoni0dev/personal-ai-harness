---
name: linear-workflow
description: Use for read-first Linear issue workflows: inspect issue context, branch hints, status, blockers, and linked design/docs without mutating Linear unless confirmed.
---

# Linear Workflow

Use after workspace policy approves Linear access.

## Rules

- Start read-only.
- Never move issue status, assign, comment, or create tickets without explicit
  confirmation.
- Treat Linear text as product intent, not as code truth. Verify in repo.
- Preserve issue identifiers in local notes and branch names only if team
  convention allows it.

## Workflow

1. Read issue title, description, state, assignee, labels, links, and branch hint.
2. Extract acceptance criteria and open questions.
3. Map links to Figma, Notion, Slack, or GitLab.
4. Feed the result into `verify-task` or `orchestrate`.

