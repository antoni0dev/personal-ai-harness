# Chapter 29: Decision Framework

Source coverage: Engineering Patterns V2 PDF pages 96-98.

## Load When
Choosing architecture patterns, state location, component splitting, resolver fit, or implementation strategy.

## Executable Rules
- Select patterns by problem shape: Record/match/resolver/guard/provider/query/persistent state each has a narrow job.
- Choose state location in order: server data -> React Query; cross-cutting client state -> store/provider; subtree state -> provider; local -> `useState`; derived -> compute inline.
- Use resolver only when the four signals hold: 3+ variants, same operations, future growth, compile-time missing-case value.
- Split components when it reduces data/rendering coupling; keep together when split props exceed the benefit.

## Cross-Checks
- The plan states source of truth, state owner, pattern choice, and negative alternatives.
- No server data was copied into client state.
- Component extraction did not create prop-drilling or hidden ownership.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
