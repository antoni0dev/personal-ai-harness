---
id: functional-core
cursorDescription: Pure transformations, pipe/attempt usage, and boundary validation rules.
cursorGlobs: **/*.ts, **/*.tsx
cursorAlwaysApply: false
codexInclude: true
---

# Functional Core

- Keep data transformations pure.
- Use pipeline-style composition for standalone transformations when it improves
  readability. Use method chaining for fluent object APIs such as arrays and
  query builders.
- If any step in a transformation pipeline can throw and a user-facing fallback
  is needed, wrap the pipeline once in the repo's recovered-error helper.
- Otherwise, let errors bubble naturally instead of adding shallow try/catch
  wrappers.
- Use assertion helpers at validated boundaries for required runtime values.
- Keep runtime constants and derived types together when the repo follows a
  `core.ts` convention; keep pure types in `types.ts`.

