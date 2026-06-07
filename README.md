# Personal AI Harness

A portable, process-enforcing harness for coding agents across Codex, Claude, and Cursor. It turns an
instruction-heavy setup into one that makes the right behavior the path of least resistance: a context pack at the
start, an advisory planning checkpoint, an evidence ledger, review routing, and a finish gate that blocks risky
commits missing evidence.

Everything here is repo-agnostic. Copy the pieces you want into a project and wire the hooks locally.

## What's in here

| Path | What |
| --- | --- |
| `.ai-harness/scripts/` | The lifecycle scripts: `context-pack`, `ledger`, `review-router`, `finish-gate`, `leak-scan`, `check`. |
| `hooks/templates/` | Generic Claude Code hook wrappers that drive the scripts, plus the `settings.local.json` wiring. |
| `skills/process-harness/` | A skill that teaches an agent the lifecycle and when to run each script. |
| `skills/engineering-patterns-v2/` | Task-triggered chapter cards of senior TS/React architecture patterns (generic subset). |
| `docs/adoption.md` | How to roll this into a repo. |

## Lifecycle

```text
intake -> context-pack -> planning-checkpoint -> implementation
-> evidence-ledger -> review-router -> verification -> finish-gate
```

## Commands

```sh
.ai-harness/scripts/context-pack            # repo context: branch, dirty files, instructions, test cmds, risky surfaces
.ai-harness/scripts/ledger init "Task"      # start a task ledger (clears stale review/verify markers)
.ai-harness/scripts/review-router            # JSON: risk level + required reviews/checks for the current diff
.ai-harness/scripts/finish-gate              # exit 2 (block) if risky changes lack ledger + fresh review + fresh verify
.ai-harness/scripts/check                    # smoke test: scripts present + leak-scan clean
```

## Install into a repo

```sh
# 1) scripts
cp -R ai-harness-core/.ai-harness/scripts <your-repo>/.ai-harness/scripts

# 2) hooks (local-private; the .local.sh suffix keeps them out of git)
#    see hooks/templates/README.md for the settings.local.json wiring
```

See `docs/adoption.md` for the full rollout, and `hooks/templates/README.md` for the hook wiring.

## Design notes

- **Advisory during implementation, blocking only at commit/finish** for risky work missing evidence.
- **Markers are freshness-checked.** A review/verify marker counts only if it is newer than the most recent tracked
  edit, so a later change re-arms the gate. `ledger init` clears prior markers so a new task starts clean.
- **Finish-gate exit code must propagate.** The hook wrapper uses `|| exit $?`; swallowing the exit code makes the
  block silently advisory.
- **Risk is computed from the working tree AND the branch-vs-base diff,** so PR-time gating still sees risk when the
  work is already committed.

## Local state (never committed)

```text
.ai-harness/local/ledgers/        # one markdown ledger per task
.ai-harness/local/session/        # current-ledger pointer + ledger/review/verify/edit markers
.ai-harness/local/leak-terms.txt  # repo-private terms for leak-scan
```

`.gitignore` already excludes `.ai-harness/local/` and `**/*.local.*`.
