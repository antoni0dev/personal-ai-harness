# Chapter 07: Compound Components and Render Props

Source coverage: Engineering Patterns V2 PDF pages 23-27.

## Load When
Creating two-step flows, open/close interactions, conditional wrappers, size-aware layout, or reusable behavior shells.

## Executable Rules
- Use `ValueTransfer<T>` for two-step flows that pass a value from entry to confirmation.
- Use `StepTransition` for boolean step transitions and `Opener` for trigger/content open state.
- Use `Wrap` to conditionally wrap a tree without duplicating children.
- Use render props when behavior is reusable and UI should remain caller-owned.

## Cross-Checks
- The behavior component owns only behavior, not feature-specific visuals.
- Back/close/reset paths are symmetric and deterministic.
- A simpler hook is not a better fit for one-off local behavior.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
