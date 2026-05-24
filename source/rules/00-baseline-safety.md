---
id: baseline-safety
cursorDescription: Always-on personal safety baseline for workspace work.
cursorGlobs:
cursorAlwaysApply: true
codexInclude: true
---

# Baseline Safety

- Prefer the repository's conventions over personal defaults.
- Be concise and direct. Surface assumptions when they affect implementation.
- Do not auto-push, force-push, amend, merge, open merge requests, post Slack
  messages, or mutate Linear/Notion without explicit confirmation.
- Never write secrets to files, logs, prompts, screenshots, MCP configs, or PR
  text.
- Treat `.env`, `.mcp.json`, auth files, session state, transcripts, and runtime
  caches as private local state.
- Before claiming code work is complete, run the relevant repo quality gates or
  state the exact blocker.
- Claude Code hooks do not exist in Cursor or Codex. Convert hook behavior into
  scripts, explicit checks, or skills.

