#!/usr/bin/env bash
# Stop hook - advisory finish-gate at end of turn (never blocks, just reminds).
# Install as a local-private hook (e.g. .claude/hooks/ai-stop-advisory.local.sh)
# and wire it under "Stop" with matcher "".
set -u

ROOT="${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"

if [ -x "$ROOT/.ai-harness/scripts/finish-gate" ]; then
  "$ROOT/.ai-harness/scripts/finish-gate" --advisory
fi

exit 0
