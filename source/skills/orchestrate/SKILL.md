---
name: orchestrate
description: Use for complex workspace tasks that need exploration, planning, implementation, verification, review, and QA while preserving main-agent architecture judgment.
---

# Orchestrate

Use for non-trivial tickets, design implementations, migrations, or risky bug
fixes.

## Ownership

- Main session owns architecture, source-of-truth decisions, API semantics,
  provider topology, casino risk judgment, and final synthesis.
- Subagents or sidecar sessions may gather facts, implement bounded file-scoped
  work, run QA, or review.
- Do not let a cheaper/faster agent choose the architecture.

## Workflow

1. Read repo guidance and inspect relevant files.
2. Run `verify-task` for bugs or ambiguous scope.
3. Produce acceptance criteria and affected app/package scope.
4. Implement in small, reviewable slices.
5. Run `quality-gates`.
6. Run `pr-audit` and `project-qa` or `deep-qa` when user-visible or risky.
7. Use `casino-safety-review` for casino-domain surfaces.
8. End with changed files, checks run, residual risk, and next steps.

Keep Cursor/Codex sidecars scoped. Avoid broad autonomous rewrites in a new repo.

