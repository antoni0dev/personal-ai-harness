# Engineering Patterns V2 Cross-Check Checklists

## Pre-Implementation
- Identify the architecture boundary touched: UI, provider, query/cache, storage, SDK, chain resolver, extension bridge, real-time sync, or mutation flow.
- State the source of truth for each value and confirm no duplicated state is being introduced.
- Load the relevant chapter reference before deciding if the pattern is unclear.
- Trace the happy path and at least two failure paths before editing.
- Verify whether equivalent branches need symmetric behavior.
- Confirm tests or executable checks that will prove the change.

## Pattern Selection
- Value mapping -> `Record<Key, Value>`.
- Branching logic -> `match()`.
- JSX branching -> `<Match>`.
- Query rendering -> `<MatchQuery>`.
- 3+ future-growing variants with same operations -> resolver pattern.
- Server data -> React Query.
- Cross-cutting client state -> store/provider.
- Subtree mutable state -> `setupStateProvider`.
- Subtree read-only value -> `setupValueProvider`.
- Persisted preference -> validated persistent state hook.
- Local-only state -> `useState`.
- Derived value -> compute inline.

## Pre-Handoff Self-Audit
- No `switch/case`, nested ternary, broad `try/catch`, unjustified `useMemo/useCallback`, `as`, `any`, hardcoded feature hex, or silent user-action return.
- External boundary values are resolved exhaustively and unknown discriminants throw with context.
- Query keys include all cache-shaping inputs and auth/session scope where needed.
- Optimistic mutations include rollback and settlement reconciliation.
- Hydration gates resolve on success, error, and missing/corrupt payload paths.
- Real-time or multi-channel side effects are deduplicated and idempotent.
- Provider order and ownership remain clear.
- The relevant repo quality gate was run or the blocker is explicitly reported.

## When Unsure
- Load the closest chapter reference.
- Inspect the raw chapter extract for examples.
- Prefer a smaller pattern unless the failure mode requires the heavier architecture.
- Do not delegate architecture judgment; gather evidence and decide in the main thread.
