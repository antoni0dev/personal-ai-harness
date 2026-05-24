---
id: transfer-hygiene
cursorDescription: Prevent prior workplace data, private paths, and secrets from entering workspace harness artifacts.
cursorGlobs: **/*.md, **/*.mdc, **/*.json, **/*.toml, **/*.sh, **/*.ts
cursorAlwaysApply: false
codexInclude: true
---

# Transfer Hygiene

- Transfer rewritten summaries, not raw dotfiles or prior workplace config.
- Do not include prior company names, repo names, ticket prefixes, internal URLs,
  usernames, emails, endpoints, credentials, auth state, or absolute old-machine
  paths.
- Keep reference-derived guidance personal-only unless rewritten into generic
  principles and approved for sharing.
- Run `scripts/leak-scan` before moving the harness to another machine and after
  unpacking it.
- Prefer private git over SSH or encrypted archive transfer. Use email only as a
  last resort, and only encrypted.
