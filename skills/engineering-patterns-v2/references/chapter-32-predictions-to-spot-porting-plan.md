# Chapter 32: Predictions to Spot - The Porting Plan

Source coverage: Engineering Patterns V2 PDF pages 100-104.

## Load When
Porting patterns between modules, auditing gaps in live-update/optimistic/status/filter architecture, or sequencing migrations.

## Executable Rules
- Audit what the target already has before porting; do not copy architecture blindly.
- Port live updates per view, not as one global stream, when users need scoped freshness.
- Add optimistic updates only with rollback and WS/REST reconciliation.
- Sequence migrations by dependency: domain types, query keys, sync hooks, UI state, then polish.

## Cross-Checks
- The porting plan lists gaps, what not to port, and dependency order.
- Status branching uses Records and per-status hooks where appropriate.
- Filter taxonomy distinguishes hiding filters from ranking filters.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
