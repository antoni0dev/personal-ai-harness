# Chapter 10: State Management Patterns

Source coverage: Engineering Patterns V2 PDF pages 34-35.

## Load When
Choosing between React Query, Zustand, providers, persistent state, local state, or derived state.

## Executable Rules
- Use React Query for server/API data; do not duplicate it into client stores.
- Use providers for scoped subtree state and Zustand only for cross-cutting client state that needs granular subscriptions.
- Persistent hydration must always resolve to usable success, error, or degraded state.
- Do not add `useMemo` / `useCallback` by default; keep only when effect dependency stability or external resource lifecycle requires it.

## Cross-Checks
- State has one source of truth and no redundant mirror.
- Hydration cannot stay loading forever after corrupt/missing storage.
- Selectors or provider depth limit unnecessary re-renders.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
