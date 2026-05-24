---
id: resolver-dispatch
cursorDescription: Resolver, Record dispatcher, and exhaustive external-boundary mapping rules.
cursorGlobs: **/*.ts, **/*.tsx
cursorAlwaysApply: false
codexInclude: true
---

# Resolver Dispatch

- Use resolver/Record dispatch when a discriminant has 3+ variants, the variants
  share operations, new variants are expected, and missing handling should fail
  at compile time.
- Value-to-value mapping belongs in typed `Record<Key, Value>`.
- Value-to-logic dispatch belongs in a typed resolver table or match helper.
- External-boundary discriminants must resolve exhaustively and throw on unknown
  values. Do not use `?? fallback` for domain status/type/side/direction.
- Type Record keys from the domain union, not `string`.
- Keep dispatchers small: resolver type, variant implementations, and one
  dispatcher entrypoint.
- Use config arrays and `.every()`/`.filter()` for repetitive guard logic.

