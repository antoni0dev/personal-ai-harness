---
name: casino-safety-review
description: Use for casino-platform risk review: balances, deposits, withdrawals, bonuses, wagering, KYC/AML, responsible gambling, admin actions, permissions, and compliance copy.
---

# Casino Safety Review

Use for any change touching casino-domain risk.

## Review Checklist

- Balances, deposits, withdrawals, bonuses, wagering requirements, or payment-like
  mutations.
- KYC/AML data and document handling.
- Responsible gambling: deposit limits, self-exclusion, cooldowns, reality checks.
- Admin actions, audit trails, and player/admin permission boundaries.
- Compliance copy, jurisdiction-specific rules, and regulator-dependent behavior.
- Idempotency and retry behavior for non-idempotent mutations.

## Rules

- Never auto-retry non-idempotent mutations unless an explicit backend contract
  makes the operation safe.
- Do not invent compliance copy or jurisdiction requirements.
- Unknown legal/compliance requirements are blockers for final claims.
- Hidden admin UI is not authorization.

Return concrete findings first. If no issue is found, name the policy or contract
facts that were verified and any facts still unknown.

