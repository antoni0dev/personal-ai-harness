# Chapter 12: Chain Type System

Source coverage: Engineering Patterns V2 PDF pages 39-42.

## Load When
Defining chain IDs, namespaces, coin keys, token identities, account IDs, or runtime chain validators.

## Executable Rules
- Use canonical chain identity types and derive chain-kind categorization from runtime sources.
- Route behavior by chain kind, not raw numeric IDs or stringly typed chain names.
- Validate external chain values into domain types before they enter resolver dispatch.
- Keep token/coin/account identifiers explicit and branded where possible.

## Cross-Checks
- No raw chain ID leaks across module boundaries where a domain type exists.
- New chains update kind categorization, resolver coverage, labels, tests, and storage serialization as needed.
- Unknown chain inputs fail fast.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
