---
id: model-policy
cursorDescription: Model selection and cost discipline for Cursor and Codex work.
cursorGlobs:
cursorAlwaysApply: true
codexInclude: true
---

# Model Policy

- Use fast, lower-cost models for routine edits, simple explanations, and
  mechanical refactors.
- Use heavy reasoning models for architecture, risky migrations, PR audits,
  security/compliance review, hard debugging, and ambiguous product decisions.
- Document whether model access is Cursor-bundled or BYO API before relying on it.
- Set and respect a monthly BYO API budget if keys are used directly.
- Do not spend heavy-model calls on formatting, trivial component edits, or bulk
  mechanical changes.

