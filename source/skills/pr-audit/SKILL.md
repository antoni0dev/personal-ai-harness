---
name: pr-audit
description: Use for reviewing a branch, diff, or merge request. Prioritize correctness, regressions, tests, security, UX, and casino domain risk.
---

# PR Audit

Take a code-review stance. Findings come first.

## Workflow

1. Inspect the diff and nearby code.
2. Understand the intended behavior and previous behavior.
3. Check correctness, typing, async state, cache invalidation, forms, permissions,
   tests, and user-visible regressions.
4. Run or recommend relevant `quality-gates`.
5. Trigger `casino-safety-review` for balances, payments, KYC/AML, responsible
   gambling, admin actions, permissions, or compliance copy.

Output findings ordered by severity with file/line references. If no issues are
found, say so and name residual test gaps.

