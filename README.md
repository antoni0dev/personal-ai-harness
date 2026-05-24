# Personal AI Harness

Private, personal-first AI harness for Cursor and Codex.

The source of truth is under `source/`. Generated Cursor and Codex outputs are
written to `dist/` and can be synced into local tool config with `scripts/sync`.

This repo is intentionally personal and private. Do not commit company secrets,
runtime state, transcripts, OAuth sessions, `.mcp.json`, `.env` files, or raw
config copied from another workplace.

## Workflow

```sh
scripts/status
scripts/leak-scan fixtures/leak-scan/bad.txt
scripts/leak-scan dist
scripts/sync
```

`scripts/status` renders outputs and previews what would change. `scripts/sync`
backs up an existing Codex `AGENTS.md` before replacing it.

## Coverage

This harness now covers reusable guidance from:

- architecture and frontend engineering references, rewritten as generic personal rules for TypeScript, React,
  query state, providers, forms/mutations, resolver dispatch, functional
  transformations, realtime/storage, component flows, and quality gates.
- public and local AI-harness configuration patterns, adapted as a private source-to-live Cursor workflow
  with managed agents, rules, skills, scripts, global ignore, status/sync, and a
  source marker.

It intentionally does not copy raw prior-workplace docs, code, paths, credentials,
or company-specific architecture.

## Policy

- Keep Cursor Privacy Mode enabled until company policy says otherwise.
- Keep background/cloud agents disabled until company policy says otherwise.
- Start MCP access read-only and minimal.
- Never auto-push, force-push, amend, merge, open MRs, post Slack messages, or
  mutate Linear/Notion without explicit confirmation.
