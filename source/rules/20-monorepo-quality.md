---
id: monorepo-quality
cursorDescription: Monorepo quality gates and package-scoped verification.
cursorGlobs: package.json, pnpm-lock.yaml, yarn.lock, package-lock.json, turbo.json, nx.json, .gitlab-ci.yml, .github/workflows/**
cursorAlwaysApply: false
codexInclude: true
---

# Monorepo Quality

- Discover the actual workspace tool before running checks: pnpm/yarn/npm,
  Turbo, Nx, or custom scripts.
- Scope checks to changed apps/packages where the repo supports it. Do not assume
  a flat package-manager command is sufficient for a monorepo.
- For user client and admin dashboard changes, verify the affected app plus any
  shared package it imports.
- Prefer repo scripts and CI-required commands over invented commands.
- If generated API clients or schemas are touched, identify the source contract
  and regeneration command before editing call sites.
- Quality receipts should name commands run, app/package scope, and any skipped
  checks with reason.

