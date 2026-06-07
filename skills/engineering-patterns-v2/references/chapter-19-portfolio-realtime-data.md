# Chapter 19: Portfolio - Real-Time Data Management

Source coverage: Engineering Patterns V2 PDF pages 67-69.

## Load When
Synchronizing open/closed/hidden positions, structural sharing, portfolio cache updates, or live read models.

## Executable Rules
- Treat portfolio state as reconciled read models, not local truth.
- Apply real-time updates with pure structural-sharing functions that preserve stable references where data did not change.
- Keep open/closed/hidden or active/terminal collections consistent under every update path.
- Use query cache as the shared data surface when REST and live updates both write.

## Cross-Checks
- No update mutates cached data in place.
- Closed/hidden/removed entities leave every related collection consistently.
- Stale or duplicate updates cannot regress visible state.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
