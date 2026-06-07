# Chapter 23: Thought Process Extraction

Source coverage: Engineering Patterns V2 PDF pages 85-88.

## Load When
Choosing patterns, deciding if an abstraction is overkill, writing implementation plans, or reviewing architectural direction.

## Executable Rules
- Recognize the problem shape before choosing the pattern.
- Compare naive and Engineering Patterns V2 approaches: what compile-time or runtime failure does the pattern prevent?
- Use the smallest abstraction that prevents the real failure mode.
- Explain tradeoffs and stop when pattern cost exceeds expected change pressure.

## Cross-Checks
- The chosen pattern is justified by concrete variants, data flow, ownership, or failure modes.
- The main agent can whiteboard the system before implementation.
- No abstraction was added because it was fashionable rather than necessary.

## Use With
- `references/checklists.md` for pre-edit and pre-handoff audits.
- The raw extract if examples or nuance from the full PDF are needed.
