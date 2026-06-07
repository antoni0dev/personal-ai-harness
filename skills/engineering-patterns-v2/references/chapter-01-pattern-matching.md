# Chapter 01: Pattern Matching - match() Family

Source coverage: Engineering Patterns V2 PDF pages 8-10.

## Load When
Branching on union/discriminant values, replacing switch/case, rendering conditional JSX, adding new variants.

## Executable Rules
- Use `Record<Key, Value>` for pure value mapping and `match(value, handlers)` for value-to-logic dispatch.
- Use `<Match>` for JSX branches and `matchDiscriminatedUnion` / `matchRecordUnion` for union payload dispatch.
- A new union member must create compile errors at every incomplete handler; never hide missing cases behind defaults.
- Use config arrays with `.every()` / `.filter()` for repetitive predicates instead of nested conditionals.

## Cross-Checks
- No `switch/case` or nested ternary remains for the touched branch.
- Handler records are typed from the union, not `string`.
- Unknown external values are resolved into a domain union before matching.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
