#!/usr/bin/env bash
# PostToolUse:Bash hook - when a verification command succeeds, stamp the verify
# marker. Adjust the command matchers to your repo's check commands.
# Install as a local-private hook (e.g. .claude/hooks/ai-track-verify.local.sh)
# and wire it under "PostToolUse" with matcher "Bash".
set -u

INPUT=$(cat)
ROOT="${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel 2>/dev/null || pwd)}"
CMD=$(echo "$INPUT" | jq -r '.tool_input.command // ""' 2>/dev/null)
EXIT=$(echo "$INPUT" | jq -r '.tool_response.exit_code // .tool_response.exitCode // 1' 2>/dev/null)

if [ "$EXIT" != "0" ] || [ -z "$CMD" ]; then
  exit 0
fi

case "$CMD" in
  *"npm test"*|*"npm run check"*|*"yarn check"*|*"yarn test"*|*"yarn ts:check"*|\
  *"pnpm check"*|*"pnpm test"*|*"just check"*|*"just ts::check"*|*"cargo test"*|*"cargo clippy"*)
    if [ -x "$ROOT/.ai-harness/scripts/ledger" ]; then
      "$ROOT/.ai-harness/scripts/ledger" mark-verify "$CMD" >/dev/null 2>&1 || true
    fi
    ;;
esac

exit 0
