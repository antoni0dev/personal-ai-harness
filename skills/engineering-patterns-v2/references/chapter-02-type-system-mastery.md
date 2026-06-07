# Chapter 02: Type System Mastery

Source coverage: Engineering Patterns V2 PDF pages 10-12.

## Load When
Typing new domain models, API mappers, assertions, runtime values, const arrays, or error boundaries.

## Executable Rules
- Fail fast at runtime boundaries with `ensurePresent()` / `shouldBePresent()` and contextual error messages.
- Use `attempt()` only for user-facing recovery, alternate paths, or safe fallback values; let internal errors bubble.
- Derive unions from const arrays and keep runtime values plus derived types in `core.ts`.
- Keep `types.ts` pure: type-only imports/exports and no runtime values.

## Cross-Checks
- No `as` assertion, `any`, duplicated runtime/type union, or fallback on non-optional values.
- Boundary lookups, URL params, storage values, and API discriminants are narrowed or asserted.
- Pure domain types do not import runtime `core.ts` values unless the repo pattern explicitly allows it.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
