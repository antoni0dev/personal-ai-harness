---
id: async-query
cursorDescription: Async UI, query state, cache invalidation, and mutation recovery patterns.
cursorGlobs: **/*.ts, **/*.tsx
cursorAlwaysApply: false
codexInclude: true
---

# Async Query

- Render query-dependent UI through the repo's query-state abstraction. Do not
  hand-roll repeated loading/error/empty branches when a shared pattern exists.
- Evaluate non-query preconditions before query rendering. Auth/session/route
  guards are separate from data loading.
- Keep query success render callbacks thin. Extract typed child components when
  rendering becomes complex.
- Define invalidation or refetch behavior for every mutation.
- Use optimistic updates only when rollback is explicit and tested.
- Avoid per-observer cache reconciliation overrides on shared keys unless the
  repo already has a well-documented pattern.
- Never silently swallow async failures in user actions. Surface feedback or let
  the error boundary/toast path handle it.

