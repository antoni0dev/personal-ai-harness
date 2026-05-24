---
id: generated-boundaries
cursorDescription: Generated file, source-of-truth, API/codegen, and mirror-boundary rules.
cursorGlobs: **/generated/**, **/api/**, **/*.ts, **/*.tsx, **/*.json
cursorAlwaysApply: false
codexInclude: true
---

# Generated Boundaries

- Never hand-edit generated files unless the repo explicitly documents a safe
  exception.
- Identify the source of truth before changing generated output: OpenAPI, GraphQL
  schema, protobuf, design token source, localization source, or codegen script.
- If generated types are wrong, fix the upstream schema/source or add a pure
  mapper at the consumer boundary. Do not cast generated wire types into domain
  types.
- Generated types are wire shape. Domain shape belongs in explicit mappers.
- If a generated hook/client is missing behavior, wrap it at feature level rather
  than patching generated output.
- Generated mirror files should carry clear provenance and be regenerated through
  scripts, not edited independently.

