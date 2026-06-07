# Chapter 13: Resolver Pattern - Applied Examples

Source coverage: Engineering Patterns V2 PDF pages 42-45.

## Load When
Implementing finder, metadata, tx hash, background method, or provider resolver examples.

## Executable Rules
- Use applied resolver examples as templates: finder, token metadata, tx hash, and background method dispatch all share the same shape.
- Keep each resolver implementation variant-local and keep dispatcher code thin.
- Use typed method/input/output records for extension/background APIs.
- Prefer compile-time missing-case errors over runtime fallback behavior.

## Cross-Checks
- Variant implementations do not import UI concerns.
- Dispatcher does not contain business logic beyond kind resolution and validation.
- Tests cover each supported variant and the unsupported path.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
