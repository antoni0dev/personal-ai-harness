---
id: policy-and-recon
cursorDescription: Apply before using AI tools or automation on workspace code.
cursorGlobs:
cursorAlwaysApply: true
codexInclude: true
---

# Policy And Recon

- Confirm the company AI policy before sending private code, designs, screenshots,
  Slack content, Notion content, or repo metadata to any model or MCP server.
- Keep Cursor Privacy Mode enabled until policy says otherwise.
- Keep background/cloud agents disabled until policy says otherwise.
- Start with read-only, minimal MCP access. Add write access only after approval
  and repeated value.
- Inspect the repo before enforcing patterns: package manager, workspaces, CI,
  user/admin app paths, generated clients, test setup, design system, branch
  rules, and merge request norms.
- During the first 1-2 sprints, observe team review style and ship small changes
  the team's way before promoting any rule into shared repo docs.

