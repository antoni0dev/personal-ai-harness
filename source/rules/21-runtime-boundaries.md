---
id: runtime-boundaries
cursorDescription: Multi-runtime, extension, desktop, mobile, and platform boundary rules.
cursorGlobs: **/*.ts, **/*.tsx, **/*.go, **/*.json
cursorAlwaysApply: false
codexInclude: true
---

# Runtime Boundaries

- Identify the runtime before changing shared code: web, admin, extension,
  desktop, mobile, worker, server, or script.
- Shared libraries should not import app-only types, browser-only globals, or
  platform-only APIs unless that is their explicit job.
- Platform bridges should stay thin: serialize messages, validate boundaries, and
  delegate business logic to shared modules.
- Cross-runtime data must be serializable and version-tolerant where applicable.
- Auth/session/logout transitions should tear down timers, streams,
  subscriptions, and pending reconnects.
- When working in a git worktree, verify whether env files and browser sessions
  exist there before doing browser QA. Prefer visual QA from the main checkout
  when local env is not copied.

