#!/usr/bin/env bash
# PreToolUse:Bash hook - block risky commits/PRs that lack ledger + review + verify.
# Install as a local-private hook (e.g. .claude/hooks/ai-finish-gate.local.sh)
# and wire it under "PreToolUse" with matcher "Bash".
#
# IMPORTANT: propagate the gate's exit code. The gate exits 2 to block; if this
# wrapper swallowed it (a plain call followed by `exit 0`), the block would never
# fire and the gate would be silently advisory. `|| exit $?` is the fix.
set -u

INPUT=$(cat)
ROOT="${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"
CMD=$(echo "$INPUT" | jq -r '.tool_input.command // ""' 2>/dev/null)

case "$CMD" in
  *"git commit"*|*"git merge"*|*"gh pr create"*)
    if [ -x "$ROOT/.ai-harness/scripts/finish-gate" ]; then
      "$ROOT/.ai-harness/scripts/finish-gate" || exit $?
    fi
    ;;
esac

exit 0
