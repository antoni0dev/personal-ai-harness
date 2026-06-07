# AI Harness Core Adoption

## Local-Private Rollout

1. Copy `.ai-harness/scripts/` into the target repo.
2. Ensure `.ai-harness/` or `.ai-harness/local/` is ignored.
3. Add Claude local hooks or settings that call:
   - `.ai-harness/scripts/context-pack` on session start.
   - `.ai-harness/scripts/ledger track-edit <file>` after edits.
   - `.ai-harness/scripts/ledger mark-verify <command>` after successful checks.
   - `.ai-harness/scripts/finish-gate` before commit or finish.
4. Add a repo-local `leak-terms.txt` for workspace isolation.
5. Keep repo-specific rules in the repo; the core only enforces process.

## Review Markers

Agents or humans mark review completion with:

```sh
.ai-harness/scripts/ledger mark-review mutation-safety
.ai-harness/scripts/ledger mark-review security
```

The finish gate requires ledger, review, and verification markers for high-risk
changes.
