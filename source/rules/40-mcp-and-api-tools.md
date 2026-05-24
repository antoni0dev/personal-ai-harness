---
id: mcp-and-api-tools
cursorDescription: Safe MCP and API usage for GitLab, Linear, Figma, Notion, Slack, OpenAI, and Anthropic.
cursorGlobs: **/.cursor/mcp.json, **/.mcp.json, **/*.sh, **/*.ts
cursorAlwaysApply: false
codexInclude: true
---

# MCP And API Tools

- Use environment variables or local secret manager references. Never place token
  values directly in config files.
- Start with read-only GitLab and Linear access. Mutations require explicit
  confirmation.
- Prefer `glab` and GitLab APIs for GitLab repos. Do not assume GitHub tooling.
- Use Figma REST/PAT reads for deterministic design extraction only after policy
  approval.
- Keep Notion read-only until writes are explicitly useful and approved.
- Avoid broad Slack search. Never post Slack messages without confirmation.
- Add OpenAI developer docs MCP for current OpenAI/Codex API documentation.
- Use Cursor-provided Anthropic models first unless BYO Anthropic API usage is
  approved and budgeted.

