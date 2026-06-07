# Chapter 05: Functional Composition - pipe()

Source coverage: Engineering Patterns V2 PDF pages 17-21.

## Load When
Building pure transformation pipelines, mappers, formatters, validators, or multi-step data derivation.

## Executable Rules
- Use `pipe()` for standalone pure transformation pipelines where each step has one responsibility.
- Prefer array/object method chaining only for native collection fluency; use `pipe()` when named transformation steps improve traceability.
- Wrap a throwing pipeline once with `attempt()` only at a recovery boundary.
- Keep pipeline stages pure and typed; no side effects inside mappers.

## Cross-Checks
- Each pipeline step can be unit-tested independently.
- No mutation of API/storage/query payloads.
- Error context is added at the boundary, not scattered through every step.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
