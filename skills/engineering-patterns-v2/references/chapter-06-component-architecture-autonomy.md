# Chapter 06: Component Architecture and Autonomy

Source coverage: Engineering Patterns V2 PDF pages 21-23.

## Load When
Splitting React components, moving hooks, designing feature folders, or reducing prop drilling.

## Executable Rules
- Prefer one main component per file and feature-based folders over generic component bins.
- Domain components should read their own hooks when that keeps ownership clear.
- Colocate state with the smallest consumer subtree that needs it.
- Extract only when it reduces real complexity or isolates an independent data/rendering concern.

## Cross-Checks
- No domain data is drilled through several levels solely to reach one consumer.
- New files follow repo naming and feature organization.
- Extraction did not create a component with many reconnection props and no reuse value.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
