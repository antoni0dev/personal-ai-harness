---
id: forms-mutations
cursorDescription: Form, validation, mutation, and user-action safety rules.
cursorGlobs: **/*.ts, **/*.tsx
cursorAlwaysApply: false
codexInclude: true
---

# Forms And Mutations

- Keep form schemas and UI constraints aligned with backend contracts.
- For multi-step flows, model state explicitly. Avoid implicit jumps between
  steps.
- Equivalent flows must stay symmetric: validation, fallback, invalidation,
  disabled states, and recovery behavior should match.
- Never use silent early returns in submit/click handlers. If blocked, show the
  reason or disable the action with an accessible explanation.
- Mutations that can affect money-like state, identity, permissions, or admin
  actions must not auto-retry unless an idempotency contract is verified.
- Use request ids, cancellation, or stale-response guards when async transitions
  can race.

