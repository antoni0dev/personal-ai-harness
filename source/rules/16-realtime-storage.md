---
id: realtime-storage
cursorDescription: Real-time sync, storage abstraction, reconciliation, and boot-sequence safety.
cursorGlobs: **/*.ts, **/*.tsx
cursorAlwaysApply: false
codexInclude: true
---

# Realtime And Storage

- Treat realtime streams as cache updaters, not separate sources of truth.
- Keep REST/query refresh as the authoritative recovery path unless the backend
  contract says otherwise.
- Prefer shared/ref-counted subscriptions over duplicate connections per
  component.
- Reconnection should use cooldown/backoff and avoid duplicated side effects.
- Storage keys should be centralized and typed.
- Storage access should sit behind an interface or dependency root when multiple
  runtimes/platforms exist.
- Boot sequences that load persisted state must resolve deterministically and
  expose errors instead of blocking forever.
- Reconciliation code must operate on the selected/domain shape it receives, not
  on a guessed raw API shape.

