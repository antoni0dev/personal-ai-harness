# Chapter 22: Anti-Patterns from Production

Source coverage: Engineering Patterns V2 PDF pages 83-85.

## Load When
Performing self-audit, reviewing generated code, fixing flaky flows, or touching real-time/hydration/user-action paths.

## Executable Rules
- Hydration gates must always resolve; degraded usable state beats permanent loading.
- Do not silently return from user actions; disable invalid actions or show feedback.
- Guard only known-bad live updates; preserve the primary success path.
- Reliability fallbacks must be symmetric across equivalent branches and terminal outcomes.

## Cross-Checks
- No stuck loading, silent drop, asymmetric fallback, stale WS block, or invalid structural-sharing assumption was introduced.
- Every blocked event/action has a named reason and user/system recovery path.
- Equivalent branches were checked together, not one at a time.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
