---
id: sensitive-surfaces
cursorDescription: Extra review rules for cryptography, signing, payment, identity, auth, and privileged operations.
cursorGlobs: **/*.ts, **/*.tsx, **/*.go, **/*.rs
cursorAlwaysApply: false
codexInclude: true
---

# Sensitive Surfaces

- Treat cryptography, signing, key material, payment-like operations, identity,
  authentication, permissions, and admin actions as high-sensitivity surfaces.
- Do not modify low-level sensitive modules without explicit review.
- Never log secrets, raw payloads containing PII, key material, vault shares,
  private documents, auth tokens, or payment details.
- After refactoring sensitive flows, verify both success and failure paths.
- For signing/payment/account mutations, confirm idempotency, rollback, and
  duplicate-submit behavior before claiming safety.
- If review requirements are unknown, stop and ask rather than assuming ordinary
  feature-change rules apply.

