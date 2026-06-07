# Chapter 17: Perps Module - Thought Process and Architecture

Source coverage: Engineering Patterns V2 PDF pages 60-63.

## Load When
Designing trading forms, parameter providers, live price/order/position data flow, or execution-oriented UI.

## Executable Rules
- Model trading UI as layered state: market context, form parameters, derived quote/read models, then execution.
- Use scoped providers for independently changing form parameters.
- Keep derived calculations pure and colocated near domain boundaries.
- Execution flows must surface validation, risk, and terminal states explicitly.

## Cross-Checks
- Input state, derived quote state, and submitted mutation state are not collapsed into one blob.
- Equivalent buy/sell or yes/no branches are symmetric.
- Live data updates reconcile with query/cache state instead of duplicating stores.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
