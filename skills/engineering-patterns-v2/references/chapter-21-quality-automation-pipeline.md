# Chapter 21: Quality Automation Pipeline

Source coverage: Engineering Patterns V2 PDF pages 80-83.

## Load When
Adding checks, changing lint/test/build tooling, preparing commits, or converting rules into enforcement.

## Executable Rules
- Turn repeated architecture rules into executable lint/test/build checks when feasible.
- Run the repo quality gate after code changes; docs-only work can use lighter checks.
- Use dead-code detection and typecheck as architecture feedback, not cleanup afterthoughts.
- Prefer autofix only where tooling is deterministic and safe.

## Cross-Checks
- The relevant repo command passed or the failure is reported with exact blocker.
- New conventions have a test/lint/CI path if they are important enough to enforce.
- No broad formatting or metadata churn obscures the meaningful change.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
