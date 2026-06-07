# Chapter 03: MatchQuery and Async State

Source coverage: Engineering Patterns V2 PDF pages 12-14.

## Load When
Rendering React Query state, changing query options, adding loading/error/success UI, or composing async reads.

## Executable Rules
- Render query-dependent UI through `<MatchQuery>`; preconditions live before the query state renderer.
- Give every query an explicit cache/invalidation/refetch strategy; “it will refetch” is not a strategy.
- Keep success callbacks thin; extract a typed child when the success branch grows complex.
- Use resolved assert hooks only under a guard or successful query branch.

## Cross-Checks
- No manual `if (isLoading)`, `if (error)`, or `!data` query rendering in touched UI.
- Query keys include all cache-shaping inputs and session/auth scope where needed.
- Error and pending states are intentional and testable.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
