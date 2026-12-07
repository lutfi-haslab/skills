---
name: handoff
description: "Produce a crisp, zero-fluff session handoff: current state, exact files changed, verified vs. unverified checks, open risks, and next concrete action."
disable-model-invocation: true
---

# Handoff

Transfer context cleanly between sessions, phases, or agents without losing state or repeating work.

## 1. Gather Ground Truth
Run quick read-only checks before writing:
- `git status -s` and `git diff --stat`
- `.kanban/kanban.md` (if present) for active card status

## 2. Output Format (Keep Under 25 Lines)
- **Goal & Status**: 1-line summary (`In Progress` | `Blocked` | `Ready for Review`).
- **Completed**: Bullet list of concrete changes with `path/to/file` references.
- **Verification Observed**: Exact commands run and their real pass/fail output (explicitly mark anything *not* run).
- **Open Risks / Decisions**: Unresolved blockers, one-way-door warnings, or pending user choices.
- **Next Action**: The exact first command or step the next session should take.
