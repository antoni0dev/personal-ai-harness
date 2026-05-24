---
id: component-flow
cursorDescription: Component autonomy, compound components, and explicit flow/state-machine guidance.
cursorGlobs: **/*.tsx
cursorAlwaysApply: false
codexInclude: true
---

# Component Flow

- Prefer one main component per file unless local convention says otherwise.
- Domain components may read their own hooks when it keeps ownership clear.
- Avoid defining components inside components.
- Use compound/render-prop helpers for reusable open/close, two-step, and
  controlled-value behavior when the repo provides them.
- Model complex flows as explicit state graphs with deterministic back/forward
  transitions.
- URL, provider state, storage, and query state each need a clear owner. Do not
  duplicate source of truth.
- Text and controls must fit across desktop and mobile. Verify compact states,
  long labels, and error text.

