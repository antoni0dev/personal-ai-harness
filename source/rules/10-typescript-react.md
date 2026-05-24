---
id: typescript-react
cursorDescription: TypeScript and React implementation standards for client work.
cursorGlobs: **/*.ts, **/*.tsx
cursorAlwaysApply: false
codexInclude: true
---

# TypeScript And React

- Types are truth. Do not add defensive optional chaining or defaults to values
  already required by type.
- Prefer `type` over `interface` unless defining a class contract.
- Avoid `as` assertions. Fix boundaries, derive precise types, or validate first.
- Derive unions from const arrays when runtime values and types must stay in sync.
- Prefer Records, config tables, and pattern matching helpers over `switch` or
  nested ternaries.
- Keep data transformations pure and colocated near feature boundaries.
- Use object parameters for functions with more than one meaningful argument.
- Let React Compiler handle ordinary memoization. Do not add `useMemo` or
  `useCallback` by default.
- Keep components module-level, not defined inside other components.
- Let domain components read their own hooks when ownership stays clearer.

