# Chapter 11: The Resolver Pattern

Source coverage: Engineering Patterns V2 PDF pages 35-39.

## Load When
Adding multi-chain/multi-variant operations with shared behavior: balances, sends, discovery, validators, providers, or status engines.

## Executable Rules
- Use resolver pattern when 3+ variants share the same operation set and future variants are expected.
- Define a resolver contract, a `Record<Kind, Resolver>` implementation map, and a small dispatcher.
- Adding a new variant must fail compilation until every required resolver is implemented.
- For supported subsets, derive a subset union from a const array and validate with `isOneOf()` before dispatch.

## Cross-Checks
- No `switch` on chain/status/provider kind.
- Resolver map is exhaustive over the intended union and typed with `satisfies` or a strict Record.
- Unsupported variants throw with context instead of defaulting.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
