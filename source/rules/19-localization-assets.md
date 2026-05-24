---
id: localization-assets
cursorDescription: User-facing text, translation, icon, and asset usage rules.
cursorGlobs: **/*.ts, **/*.tsx, **/*.json
cursorAlwaysApply: false
codexInclude: true
---

# Localization And Assets

- Route user-facing text through the repo's localization/i18n system when one
  exists.
- Edit the source locale or canonical message catalog first, then run the repo's
  translation/sync command.
- Do not invent compliance, legal, or policy copy.
- Use exact approved icons and assets for brands, payment methods, providers,
  chains, products, and venues. If the asset is missing, treat it as a design or
  product blocker.
- Icons should inherit color where possible and follow the repo's SVG/icon
  wrapper convention.
- Avoid inline/static styling for assets when design tokens or primitives exist.

