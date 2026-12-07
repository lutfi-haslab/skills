---
name: handoff
description: "Produce a crisp, zero-fluff session handoff so another agent or future session can resume immediately: exact files changed, verified vs. unverified checks, open risks, and next concrete action."
disable-model-invocation: true
---

# Handoff

Transfer context cleanly between sessions, phases (e.g., Discovery -> Implementation -> Review), or agents without losing state or repeating work.

## 1. Gather Ground Truth First
Run read-only checks before writing the handoff—never rely on memory:
- `git status -s` and `git diff --stat`
- `git log -n 3 --oneline` (to confirm recent commits)
- `.kanban/kanban.md` (if present) for active card status and acceptance criteria

## 2. Handoff Structure
Keep the handoff concise, factual, and scannable:
- **Goal & Status**: 1-line summary + status (`In Progress` | `Blocked` | `Ready for Review`).
- **Completed**: Bullet list of concrete changes with exact `path/to/file` references and key decisions made.
- **Verification Observed**:
  - **Passed**: Exact commands run and observed pass counts/results.
  - **Not Run / Failed**: Explicitly list anything not yet verified or currently failing.
- **Open Risks & Decisions**: Unresolved blockers, one-way-door warnings, or questions waiting on the user.
- **Next Action**: The exact first command, file, or skill (`/lutfi-mode`, `/review`, `/commit`) the next session should execute.

## 3. Optional Persistence
- If `.kanban/kanban.md` is used in the repo, update the active card's status/notes so the board stays the single source of truth.
