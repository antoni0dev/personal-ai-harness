---
id: casino-safety
cursorDescription: Casino platform risk checks for player/admin, payments, compliance, and responsible gambling flows.
cursorGlobs: **/*.ts, **/*.tsx
cursorAlwaysApply: false
codexInclude: true
---

# Casino Safety

- Treat balances, deposits, withdrawals, bonuses, wagering requirements, KYC/AML,
  and responsible gambling flows as high-risk.
- Never auto-retry non-idempotent mutations such as payments, account changes,
  bonus claims, or admin actions unless the backend contract explicitly defines
  safe idempotency.
- Preserve player/admin permission boundaries. Admin UI must not rely on hidden
  buttons as authorization.
- Admin actions should have clear audit-trail expectations.
- Do not invent compliance copy. Verify legal/compliance text against workspace policy
  or product-approved source material.
- For responsible gambling surfaces, verify applicable requirements before
  changing deposit limits, self-exclusion, cooldowns, or reality-check flows.
- Unknown jurisdiction or regulator rules are blockers for final compliance
  claims, not reasons to guess.

