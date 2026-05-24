---
id: state-provider
cursorDescription: State location, provider composition, persisted state, and hydration rules.
cursorGlobs: **/*.ts, **/*.tsx
cursorAlwaysApply: false
codexInclude: true
---

# State And Providers

- Server/API data belongs in the repo's query layer.
- Cross-cutting client state belongs in the established store pattern.
- Sibling subtree state belongs in feature-scoped providers, not global state.
- Read-only computed context should be separated from mutable state context when
  consumers differ.
- Persisted state must validate and migrate stored values at the boundary.
- Hydration gates must resolve to success, error, or timeout fallback. Never leave
  users stuck loading.
- Compose providers at the feature or view root where practical. Do not inflate
  the global provider tree for local concerns.
- Split independently-updated sibling state into smaller providers to reduce
  render blast radius.

