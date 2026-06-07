---
name: process-harness
description: Use when the user asks to "improve orchestration", "use the AI harness", "run context pack", "create evidence ledger", "route reviews", "finish gate", or when implementing complex work that needs process evidence across Codex, Claude, or Cursor.
---

# Process Harness

Use this skill to enforce the local AI task lifecycle:

```text
context pack -> planning checkpoint -> implementation -> evidence ledger -> review routing -> verification -> finish gate
```

## Workflow

1. If `.ai-harness/scripts/context-pack` exists, run it before planning.
2. For non-trivial implementation, start a local ledger:
   `.ai-harness/scripts/ledger init "<task>"`.
3. Before editing complex code, answer:
   source of truth, boundary, state/cache owner, failure modes, symmetry,
   and verification commands.
4. After inspecting or changing files, run:
   `.ai-harness/scripts/review-router`.
5. Route required reviews from the JSON output.
6. After checks pass, mark verification:
   `.ai-harness/scripts/ledger mark-verify "<command>"`.
7. Before commit/finish, run:
   `.ai-harness/scripts/finish-gate`.

## Rules

- The ledger is local-private. Do not commit it unless the repo explicitly says so.
- Treat hooks as enforcement for Claude; Codex and Cursor should run the same scripts manually.
- If a repo lacks `.ai-harness/scripts`, fall back to the closest repo-specific skills and mention that the process harness is not installed.
