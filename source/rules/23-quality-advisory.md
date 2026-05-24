---
id: quality-advisory
cursorDescription: Optional advisory quality checks for architecture, complexity, duplication, generated freshness, and type-aware linting.
cursorGlobs: package.json, **/*.ts, **/*.tsx, **/*.json
cursorAlwaysApply: false
codexInclude: true
---

# Quality Advisory

- Distinguish mandatory fast checks from advisory checks.
- Run architecture/import-boundary checks when moving modules or changing public
  surfaces.
- Run type-aware linting when touching async code, promises, effects, or
  infrastructure.
- Run duplication or complexity checks when a change copies logic or grows
  branching.
- Run generated freshness checks when generated clients, schemas, translations,
  or mirrors are involved.
- Quality receipts should say which advisory checks were relevant and whether
  they were run or skipped.

