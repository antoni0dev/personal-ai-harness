#!/usr/bin/env bash
# PostToolUse:Edit|Write|MultiEdit hook - record each edited file on the ledger and
# stamp the "edit" marker so review/verify must happen AFTER the latest change.
# Install as a local-private hook (e.g. .claude/hooks/ai-track-edit.local.sh)
# and wire it under "PostToolUse" with matcher "Edit|Write|MultiEdit".
set -u

INPUT=$(cat)
ROOT="${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"
FILE=$(echo "$INPUT" | jq -r '.tool_input.file_path // empty' 2>/dev/null)

if [ -n "$FILE" ] && [ -x "$ROOT/.ai-harness/scripts/ledger" ]; then
  "$ROOT/.ai-harness/scripts/ledger" track-edit "$FILE" >/dev/null 2>&1 || true
fi

exit 0
