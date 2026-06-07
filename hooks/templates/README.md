# Hook templates

Generic, copy-paste hook wrappers that drive the `.ai-harness/scripts/` lifecycle from Claude Code. They are
templates: copy them into your repo as local-private hooks (the `.local.sh` suffix keeps them out of git) and wire
them in `.claude/settings.local.json`.

The wrappers are deliberately thin - all logic lives in `.ai-harness/scripts/`, so Codex and Cursor can run the
same scripts manually without a hook runner.

## Install

```sh
mkdir -p .claude/hooks
for f in ai-context-pack ai-finish-gate ai-stop-advisory ai-track-edit ai-track-verify; do
  cp hooks/templates/$f.sh .claude/hooks/$f.local.sh
  chmod +x .claude/hooks/$f.local.sh
done
```

## Wire (`.claude/settings.local.json`)

```json
{
  "hooks": {
    "SessionStart": [
      { "matcher": "", "hooks": [{ "type": "command", "command": ".claude/hooks/ai-context-pack.local.sh" }] }
    ],
    "PreToolUse": [
      { "matcher": "Bash", "hooks": [{ "type": "command", "command": ".claude/hooks/ai-finish-gate.local.sh" }] }
    ],
    "PostToolUse": [
      { "matcher": "Edit|Write|MultiEdit", "hooks": [{ "type": "command", "command": ".claude/hooks/ai-track-edit.local.sh" }] },
      { "matcher": "Bash", "hooks": [{ "type": "command", "command": ".claude/hooks/ai-track-verify.local.sh" }] }
    ],
    "Stop": [
      { "matcher": "", "hooks": [{ "type": "command", "command": ".claude/hooks/ai-stop-advisory.local.sh" }] }
    ]
  }
}
```

## Notes

- `ai-finish-gate.sh` propagates the gate's exit code (`|| exit $?`). Do not replace that with a bare call followed
  by `exit 0` - the gate exits 2 to block, and swallowing it makes the gate silently advisory.
- `ai-track-verify.sh` matches your repo's check commands; edit the `case` list to fit.
- Markers live in `.ai-harness/local/session/`. `ledger init` clears stale review/verify markers, and the gate
  treats a review/verify marker as valid only if it is newer than the most recent tracked edit.
