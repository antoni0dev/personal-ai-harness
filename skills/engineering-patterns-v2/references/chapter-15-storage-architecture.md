# Chapter 15: Storage Architecture

Source coverage: Engineering Patterns V2 PDF pages 48-55.

## Load When
Designing storage APIs, persistent settings, vault storage, extension/desktop backends, or hydration gates.

## Executable Rules
- Define platform-agnostic storage interfaces and inject platform implementations at app boot.
- Use centralized storage keys and per-feature storage contracts to avoid collisions.
- Load boot-critical storage in a data gate and render pending/error/success intentionally.
- Persistent values need validation for schema evolution and safe fallbacks.

## Cross-Checks
- Hydration completion is unconditional across success, error, and missing payload.
- No business logic reaches directly into platform storage when an injected interface exists.
- Secrets/vault material stays behind the encrypted storage boundary.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
