# Engineering Patterns V2 - Quick Reference Cheat Sheet

One-page navigator from common engineering questions to the chapter that has the answer. Pair with the decision-framework chapter (29) for at-a-glance pattern selection.

## "What pattern do I use for...?"

| Symptom in code | Load chapter |
|-----------------|--------------|
| switch/case on a domain discriminant | 01 (pattern matching) |
| `as` type assertion to silence the compiler | 02 (type system) |
| Manual `if (isLoading) ... if (error) ...` blocks | 03 (MatchQuery) |
| Prop-drilled state through 3+ components | 04 (providers) |
| Repeated `.map(...).filter(...).reduce(...)` | 05 (pipe) |
| Parent fetches data, passes via prop | 06 (component autonomy) |
| Sibling components sharing tightly-coupled state | 07 (compound components) |
| Multi-step UI, each step is a "page" | 08 (view-based navigation) |
| Form with optimistic mutation + rollback | 09 (forms/mutations) |
| Choosing Zustand vs Context vs useState | 10 (state management) |
| 3+ chains/order-types/providers, same ops | 11, 13, 25 (resolver) |
| Type-narrowing per chain/variant | 12 (chain type system) |
| "Where does this code live?" | 14 (monorepo) |
| Persistent storage across refresh | 15, 28 (storage) |
| Browser-extension code | 16 (extension architecture) |
| Perps-specific module work | 17 |
| Order submission flow | 18 (trading order flow) |
| Portfolio data with live updates | 19 (portfolio realtime) |
| WebSocket subscription/coordinator | 20 (WS architecture) |
| Build/lint/test pipeline drift | 21 (quality automation) |
| Spotting production-grade bugs | 22 (anti-patterns) |
| Reasoning about "why is this slow/broken?" | 23 (thought process) |
| Learning the codebase fast | 24 (learning path) |
| "Which decision tree applies?" | 29, 30 (decision/quick ref) |
| Live prediction-market UI | 31 |
| Porting predictions logic to spot | 32 |

## "Before editing, did I answer all 7?"

1. Source of truth
2. Boundary
3. State owner
4. Failure mode
5. Cache + invalidation
6. Symmetry (inverse operation equally robust?)
7. Executable verification

If any answer is weak, load the chapter that addresses the weakest answer first.

## "Before handoff, did I run the checklist?"

See `references/checklists.md` - covers: pre-edit, mid-implementation, pre-handoff. Run all three or risk shipping the kind of bug listed in chapter 22.

## Anti-pattern alarms (chapter 22 highlights)

- Silent fallback (`?? defaultValue`) on a domain discriminant - use `ensurePresent()`
- `as` assertion masking a real type problem - fix the source type
- Try/catch wrapping just to log - let errors bubble; use `attempt()` for user-facing
- Conditional `isHydrated = true` - always set it, even on error
- `disabled={...}` on shared `Button` (use `isDisabled`)
- Asymmetric REST fallbacks (sells covered, buys not, or vice versa)
- WS handler guard that blocks the primary user flow
- Manual edits to generated API types
- Inline mappers that already exist in `shared/features/*/mappers/`
- Intrinsic CSS Grid tracks (`min-content`, `fit-content`) on shared Table

When you spot one, fix the root cause; never paper over with a fallback.
