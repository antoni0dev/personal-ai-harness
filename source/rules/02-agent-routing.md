---
id: agent-routing
cursorDescription: Route work to the right agent role without losing main-session ownership.
cursorGlobs:
cursorAlwaysApply: true
codexInclude: true
---

# Agent Routing

- Main session owns product intent, architecture, source-of-truth decisions, and
  final integration judgment.
- Use `planner` for ambiguous scope and implementation plans.
- Use `senior-architect` for provider, query/cache, API, realtime, monorepo, or
  domain-risk architecture.
- Use `senior-implementer` for bounded implementation after the approach is set.
- Use `refactorer` for behavior-preserving cleanup.
- Use `test-writer` or `e2e-engineer` when risk requires stronger test coverage.
- Use `code-reviewer`, `frontend-reviewer`, `data-layer`, `security-reviewer`,
  `design-fidelity-reviewer`, and `casino-safety-reviewer` for focused review.
- Use `qa` for final user-facing verification.
- Subagents can gather facts, implement bounded work, or review. They should not
  silently redefine requirements or architecture.

