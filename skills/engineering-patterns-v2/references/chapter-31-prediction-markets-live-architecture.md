# Chapter 31: Prediction Markets - Multi-Venue, Live-Update Architecture

Source coverage: Engineering Patterns V2 PDF pages 70-80.

## Load When
Designing multi-venue modules, live update hooks, venue-aware providers, shallow routing, order books, or market state machines.

## Executable Rules
- Compose providers from broad/slow-changing context outward to narrow/high-frequency state inward.
- Use venue-aware hooks with shared return shapes so UI remains venue-agnostic.
- Live sync hooks subscribe to ref-counted streams, apply pure updates, write React Query cache, and unsubscribe deterministically.
- Model status renderers and filter predicates as Records; persisted filters validate against source const arrays.

## Cross-Checks
- URL state and local provider state stay in lockstep without full reloads.
- REST polling/invalidation is a recovery backstop for WS drops.
- Optimistic order state has rollback and real event reconciliation.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
