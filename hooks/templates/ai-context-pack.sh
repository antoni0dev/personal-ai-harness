#!/usr/bin/env bash
# SessionStart hook - print the repo context pack at the start of a session.
# Install as a local-private hook (e.g. .claude/hooks/ai-context-pack.local.sh)
# and wire it under "SessionStart" with matcher "".
set -euo pipefail

ROOT="${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"
SCRIPT="$ROOT/.ai-harness/scripts/context-pack"

if [ -x "$SCRIPT" ]; then
  "$SCRIPT"
fi
