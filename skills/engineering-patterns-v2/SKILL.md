---
name: engineering-patterns-v2
description: Use when implementing, reviewing, or planning complex frontend/Web3 architecture - React, Next.js, TypeScript work; provider/state/query/storage/resolver patterns; real-time data flows; trading/order/portfolio architecture; or whenever unsure which senior engineering pattern to apply. Loads task-targeted chapter references and requires pre-edit and pre-handoff cross-checks.
metadata:
  short-description: Engineering architecture patterns and cross-checks
---

# Engineering Patterns V2

A task-triggered reference of senior TypeScript/React architecture patterns, distilled into focused chapter
cards under `references/`. This is the public mirror: it contains the generic, reusable patterns only. Load the
single chapter that matches the work in front of you - never the full set.

## When to load chapters

Load the relevant chapter file when work touches any of:

- Architecture decisions or refactors
- Web3 flows (wallet, signing, transactions, RPC, real-time market data)
- React state, providers, query/cache, storage
- Resolver pattern dispatch (3+ variants of the same operation)
- Form/mutation safety, optimistic updates, rollback
- WebSocket/SSE/CDC real-time data
- Complex UI flows (multi-step forms, view-based navigation)
- "Which pattern fits here?" uncertainty

## How to load

1. Identify the relevant chapter from the groups below.
2. Load ONLY the matching `references/chapter-XX-*.md` files - never the full set.
3. Run the relevant section of `references/checklists.md` before edits and before final handoff.

## Architecture ownership

The main session owns system understanding and architecture decisions. Subagents may gather evidence, write
isolated tests, or perform independent review, but must not own architecture synthesis, API semantics, provider
topology, or final integration decisions.

## Chapter groups (public subset)

- **Foundation (01-05):** pattern matching, types, MatchQuery, providers, pipe.
- **React patterns (06, 07, 10):** component autonomy, compound components, state management.
- **Resolver and architecture (11, 12, 13, 15):** resolver pattern, chain types, resolver examples, storage.
- **Live systems (17, 19, 31, 32):** perps architecture, portfolio realtime, predictions live + porting.
- **Quality and thought process (21, 22, 23, 24, 29, 30):** quality automation, anti-patterns, thought process,
  learning path, decision framework, quick reference.

## Highest-leverage chapters by task type

| Task | Chapters |
|------|----------|
| Building or reviewing a resolver | 11, 13 |
| Adding a state provider | 04 |
| MatchQuery / async state UI | 03 |
| WebSocket/realtime feature | 19, 31 |
| Storage architecture | 15 |
| Production debugging mindset | 22, 23 |
| "Which pattern do I use?" | 29, 30 |
| Anti-patterns to avoid | 22 |

## Default cross-check habit

Before any architectural decision, answer:

1. Source of truth: where does this data live authoritatively?
2. Boundary: what is the trust boundary for this value?
3. State owner: which layer owns mutability?
4. Failure mode: what happens when this fails or is missing?
5. Cache and invalidation: who invalidates what, when?
6. Symmetry: is the inverse operation equally robust?
7. Executable verification: how will I prove this works end to end?

If any answer is weak, load the matching chapter before implementing.

## Quick rule lookup

For day-to-day pattern selection without loading a full chapter, see `references/quick-reference.md` and the
decision tables in the chapter cards.
