---
name: quality-gates
description: Use before claiming completion. Detect workspace monorepo tooling and run scoped lint, typecheck, tests, build, or generated-client checks for changed packages.
---

# Quality Gates

Run this before final completion on code changes.

## Workflow

1. Inspect lockfiles and workspace config to identify pnpm/yarn/npm, Turbo, Nx,
   or custom scripts.
2. Inspect changed files and map them to user client, admin dashboard, shared
   packages, generated clients, or tests.
3. Prefer repo scripts and CI-required commands.
4. Scope checks to changed packages/apps if supported.
5. If generated clients or schemas changed, run the repo regeneration/check
   command.
6. Report exact commands, pass/fail status, and skipped checks with reason.

Never invent a command if the repo already documents one.

