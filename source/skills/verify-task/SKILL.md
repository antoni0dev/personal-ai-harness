---
name: verify-task
description: Use before implementing a bug fix or ambiguous feature. Prove the bug, clarify success criteria, and identify repo conventions before editing.
---

# Verify Task

Use this before code changes when the request is a bug, ambiguous feature, or
high-risk flow.

## Workflow

1. Read the ticket, design, or prompt.
2. Inspect the relevant repo files before choosing an approach.
3. For bugs, reproduce or prove the bug from code, tests, logs, UI behavior, or
   product evidence.
4. For features, state success criteria, non-goals, affected app/package, and
   user/admin boundary.
5. Identify quality gates for the touched scope.
6. If casino-sensitive behavior is involved, trigger `casino-safety-review`.

Do not edit until the task is coherent enough to verify after implementation.

