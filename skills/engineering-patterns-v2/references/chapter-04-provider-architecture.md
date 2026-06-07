# Chapter 04: Provider Architecture

Source coverage: Engineering Patterns V2 PDF pages 14-17.

## Load When
Adding or refactoring providers, context hooks, shared subtree state, dependency injection, or provider order.

## Executable Rules
- Use `setupValueProvider` for read-only computed values and `setupStateProvider` for mutable subtree state.
- Providers distribute dependencies/state; hooks fetch data and components render behavior.
- Fast-changing state belongs as deep as possible to minimize re-render blast radius.
- Provider hooks must fail fast when used outside their provider.

## Cross-Checks
- Provider order is documented and preserved for all consumers.
- No provider fetches server data unless the repo explicitly models a boot/data gate provider.
- No broad provider is introduced for state consumed by a small subtree.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
