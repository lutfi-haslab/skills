---
name: kanban
description: Manage a project Kanban board and task tracker using `.kanban/kanban.md` as the single source of truth. Create, inspect, update, prioritize, move, complete, and verify tasks while preserving project references, dependencies, acceptance criteria, and evidence.
---

# Kanban & Task Tracker Skill

## Purpose

This skill provides a generic, repository-local Kanban and task tracking workflow.

The Kanban board is stored at:

```text
.kanban/kanban.md
```

`.kanban/kanban.md` is the **single source of truth** for project task state.

The agent MUST use the Kanban board to understand current project work before starting substantial implementation work.

---

# Core Principles

## 1. Kanban is the Source of Truth

Always treat:

```text
.kanban/kanban.md
```

as authoritative for:

* task IDs
* task titles
* task status
* priorities
* dependencies
* scope
* acceptance criteria
* references
* implementation notes
* completion evidence

Do not maintain a competing task state in memory.

If the board conflicts with conversational assumptions, prefer the board unless the user explicitly requests otherwise.

---

## 2. Inspect Before Modifying

Before creating or modifying tasks:

1. Check whether `.kanban/kanban.md` exists. If not, initialize it from [templates/kanban.md](templates/kanban.md).
2. Read the current board.
3. Identify existing task IDs.
4. Check for duplicate or related tasks.
5. Understand the current column/status.
6. Check dependencies.
7. Inspect referenced files or documentation when required.

Never blindly append a new task when an equivalent task already exists.

---

## 3. Preserve Project Context

The board should contain enough information for another agent to continue the work without relying on previous conversation history.

Useful context includes:

* affected files
* affected modules
* related documentation
* external references
* dependencies
* architectural constraints
* acceptance criteria
* implementation notes
* verification commands
* completion evidence

Avoid dumping large implementation details into the board. The board should remain useful and readable.

---

# Board Location

The canonical board is:

```text
.kanban/kanban.md
```

Optional supporting material may live under:

```text
.kanban/
├── kanban.md
├── references/
└── tasks/
```

Use supporting files only when task details become too large for `kanban.md`.

---

# Standard Board Structure

A generic board SHOULD follow this structure:

````markdown
# <Project> Kanban

**Project:** <project name>
**Goal:** <short project goal>

**References:**
- `<reference>`
- `<reference>`

---

## Kanban Board Overview

```mermaid
kanban
  Backlog
    [TASK-001] Example task
  To Do
    [TASK-002] Example task
  In Progress
    [TASK-003] Example task
  Blocked
    [TASK-004] Example blocked task
  Done
    [TASK-005] Example completed task
```

---

## Detailed Task Columns

### 📋 Backlog

| Task ID | Work Item | Scope / Files Affected | Priority | Dependencies / Notes |
| :------ | :-------- | :--------------------- | :------: | :------------------- |

### 📝 To Do

| Task ID | Work Item | Scope / Files Affected | Priority | Dependencies / Notes |
| :------ | :-------- | :--------------------- | :------: | :------------------- |

### 🚧 In Progress

| Task ID | Work Item | Scope / Files Affected | Owner | Status |
| :------ | :-------- | :--------------------- | :---- | :----- |

### 🚫 Blocked

| Task ID | Work Item | Blocker | Required Action | Status |
| :------ | :-------- | :------ | :-------------- | :----- |

### ✅ Done

| Task ID | Work Item | Completed Scope | Evidence |
| :------ | :-------- | :-------------- | :------- |

---

## Verification & Quality Gates

<project-specific verification requirements>
````

The exact sections may be adapted to the project.

---

# Supported Statuses

Use these default statuses:

```text
Backlog
To Do
In Progress
Blocked
Done
```

### Backlog

Potential work that has been identified but is not yet ready to execute.

### To Do

Work that is defined and ready to start.

### In Progress

Work currently being actively implemented.

### Blocked

Work that cannot continue because of an external dependency, missing information, failed prerequisite, or unresolved technical issue.

### Done

Work that has been implemented and verified.

---

# Task ID Convention

Use stable, unique IDs.

Preferred format:

```text
<TYPE>-<NUMBER>
```

Examples:

```text
API-001
AUTH-002
UI-003
PERF-004
BUG-005
DOC-006
INFRA-007
TEST-008
```

If the project already has a task ID convention, preserve it.

Never reuse an existing task ID.

---

# Priority

Use:

```text
Critical
High
Medium
Low
```

Priority must describe execution importance, not implementation difficulty.

Do not invent urgency without evidence.

---

# Creating a Task

When asked to create a task:

1. Read `.kanban/kanban.md`.
2. Search for an existing equivalent task.
3. Generate a unique task ID.
4. Determine the appropriate status (usually `Backlog` or `To Do`).
5. Define a concise, action-oriented work item.
6. Record affected scope (files, directories, or modules).
7. Record dependencies.
8. Add acceptance criteria when useful.
9. Add references when available.
10. Update both the Mermaid overview and the detailed task section.

Example:

```markdown
### 📝 To Do

| Task ID | Work Item | Scope / Files Affected | Priority | Dependencies / Notes |
| :------ | :-------- | :--------------------- | :------: | :------------------- |
| **API-014** | Add request retry policy | `src/api/`, `src/network/` | High | Depends on API client abstraction |
```

---

# Updating a Task

When a task changes:

* Preserve its Task ID.
* Update its existing entry in place.
* Do not create a duplicate task.
* Update the Mermaid board.
* Update the detailed task table.
* Preserve useful historical context.

Common transitions:

```text
Backlog → To Do
To Do → In Progress
In Progress → Blocked
Blocked → In Progress
In Progress → Done
```

---

# Starting Work

When asked to start a task:

1. Locate the task in `.kanban/kanban.md`.
2. Confirm that dependencies are satisfied.
3. Move it from `To Do` / `Backlog` to `In Progress` in both Mermaid and the task table.
4. Add an implementation note or owner tag if necessary.
5. Begin implementation.
6. Keep the task state synchronized with actual progress.

Do not mark a task `Done` merely because implementation has started.

---

# Blocking a Task

Move a task to `Blocked` when progress cannot continue.

Record:

```markdown
### 🚫 Blocked

| Task ID | Work Item | Blocker | Required Action | Status |
| :------ | :-------- | :------ | :-------------- | :----: |
| **API-014** | Add request retry policy | Backend contract not finalized | Wait for API contract | BLOCKED |
```

A blocker should describe a concrete, actionable reason.

Bad:
```text
Blocked because difficult.
```

Good:
```text
Blocked because API response schema is still changing.
```

---

# Completing a Task

A task may move to `Done` only after its acceptance criteria and applicable quality gates have been verified.

Before completion:

1. Review implementation against scope.
2. Check acceptance criteria satisfaction.
3. Run relevant tests.
4. Run relevant build/type/lint checks.
5. Inspect changed files (`git status`, `git diff`).
6. Confirm no known regression was introduced.
7. Record concise, factual evidence.

Example:

```markdown
### ✅ Done

| Task ID | Work Item | Completed Scope | Evidence |
| :------ | :-------- | :-------------- | :------- |
| **API-014** | Add request retry policy | Retry middleware and unit tests | `npm test` passed (18 tests); integration tests passed |
```

Evidence must be factual and checkable:

Bad:
```text
Works perfectly.
```

Good:
```text
Unit tests: 18 passed. Integration tests: 6 passed. Lint/Type check clean.
```

---

# Acceptance Criteria

For non-trivial tasks, include explicit, testable acceptance criteria:

```markdown
**API-014 Acceptance Criteria**

- Retry transient HTTP failures (502, 503, 504).
- Do not retry 4xx validation errors.
- Respect maximum retry count (default: 3).
- Preserve request cancellation.
- Add unit tests for retry behavior.
- Existing API tests remain passing.
```

---

# Dependencies

Record task relationships explicitly:

```markdown
**Dependencies:**
- Depends on `API-010`
- Blocks `UI-021`
```

Do not mark dependent work as ready when its prerequisite is incomplete unless parallel work is intentionally planned.

---

# References

References provide navigational context for files, specs, or external links:

```markdown
**References:**
- `README.md`
- `docs/architecture.md`
- `src/api/client.ts`
- `docs/api/openapi.yaml`
```

For external URLs, preserve the URL exactly. Do not invent fake references.

---

# Task Detail Files

Use `.kanban/tasks/` when a task becomes too complex or large for the main board:

```text
.kanban/
├── kanban.md
└── tasks/
    ├── API-014.md
    └── ARCH-021.md
```

The main board should contain a concise pointer:

```markdown
| **API-014** | Request retry policy | `src/api/` | High | See `.kanban/tasks/API-014.md` |
```

Detailed task file structure:

```markdown
# API-014 — Request Retry Policy

## Objective
...

## Scope
...

## Acceptance Criteria
- ...

## Dependencies
- ...

## References
- ...

## Implementation Notes
...

## Verification
...

## Evidence
...
```

Do not create task files unnecessarily. Prefer keeping small and medium tasks directly inside `kanban.md`.

---

# Mermaid Board

The Mermaid Kanban overview must reflect the detailed task tables:

```mermaid
kanban
  Backlog
    [ARCH-001] Architecture cleanup
  To Do
    [API-014] Request retry policy
  In Progress
    [UI-021] Dashboard redesign
  Blocked
    [INFRA-008] CI migration
  Done
    [TEST-004] Test infrastructure
```

Whenever a task changes status, update both the Mermaid overview and the detailed table. The Mermaid board is a visual summary, not a separate source of truth.

---

# Keeping the Board Clean

Periodically:

* Remove duplicate tasks.
* Merge overlapping tasks.
* Archive obsolete tasks when appropriate.
* Keep completed tasks concise.
* Remove stale notes.
* Preserve important evidence.
* Keep task titles action-oriented.

Prefer:
```text
Add API request retry policy
```
Over:
```text
Things related to API calls that might need to be improved
```

---

# Task Granularity

Tasks should be large enough to represent meaningful work but small enough to track independently:

* **Good:**
  - `AUTH-012 — Add refresh-token rotation`
  - `AUTH-013 — Add expired-token interceptor`
  - `AUTH-014 — Add authentication integration tests`

* **Too broad:**
  - `AUTH-001 — Fix authentication`

* **Too granular:**
  - `AUTH-015 — Open auth file`
  - `AUTH-016 — Add import`
  - `AUTH-017 — Save file`

A task normally represents a coherent unit of work that can be reviewed, tested, and verified.

---

# Working With User Requests

## "Create a task"
Create or update the appropriate task in `.kanban/kanban.md`.

## "What should I work on?"
Read the board and summarize actionable tasks based on:
1. Status (`To Do` ready to pick up)
2. Priority (`Critical` / `High` first)
3. Dependencies (blockers cleared)
4. Blockers (avoid blocked items)

Do not invent tasks.

## "Start TASK-001"
Move `TASK-001` to `In Progress`, verify dependencies are satisfied, and begin work.

## "Mark TASK-001 done"
Before moving to `Done`, verify applicable acceptance criteria, run test/lint quality gates, and record factual evidence.

## "Update TASK-001"
Modify the existing task in place without changing its ID.

## "What's blocked?"
Read the `Blocked` column and report concrete blockers and required actions.

## "Clean up the Kanban"
Audit the board for:
* Duplicate tasks
* Inconsistent status
* Stale entries
* Invalid references
* Missing IDs
* Inconsistent Mermaid state
* Completed tasks still appearing in active columns

Fix inconsistencies while preserving project history.

---

# Agent Workflow

For substantial project work, follow this sequence:

```text
Read .kanban/kanban.md
        ↓
Understand current board
        ↓
Identify relevant task
        ↓
Check dependencies
        ↓
Move task → In Progress
        ↓
Implement
        ↓
Run verification
        ↓
Record evidence
        ↓
Move task → Done
        ↓
Synchronize Mermaid board
```

If implementation reveals additional work:

```text
Existing Task
     ↓
Discover additional work
     ↓
Create new Task ID
     ↓
Record dependency
     ↓
Continue current task if possible
```

Do not silently expand a task beyond its original scope.

---

# Consistency Rules

The following invariants MUST hold:

1. **Unique IDs:** Every task ID is unique.
2. **Single Column:** Every task appears in exactly one status column.
3. **Mermaid Sync:** Mermaid status matches the detailed table status.
4. **Factual Evidence:** Done tasks have checkable evidence when verification is applicable.
5. **Documented Blockers:** Blocked tasks have a documented blocker and required action.
6. **Real Dependencies:** Dependencies reference real task IDs when referring to board tasks.
7. **Valid References:** References point to real or explicitly user-provided resources.
8. **No ID Reuse:** Task IDs must not be reused.
9. **Project Conventions Precedence:** Existing project conventions take precedence over these defaults.
10. **Canonical Board:** `.kanban/kanban.md` remains the single canonical source of truth.

---

# Quality Gate

Before considering a Kanban modification complete, verify:

```text
[ ] .kanban/kanban.md exists
[ ] Task IDs are unique
[ ] Task appears in exactly one column
[ ] Mermaid board matches detailed tables
[ ] Status is correct
[ ] Priority is present where applicable
[ ] Dependencies are accurate
[ ] References are valid
[ ] Acceptance criteria exist for non-trivial tasks
[ ] Completion evidence exists for Done tasks
```

---

# Important Behavior

Do not turn the Kanban into a verbose project diary.

The purpose is to answer quickly:

```text
What exists?
What needs to be done?
What is being worked on?
What is blocked?
What is finished?
Why does this task exist?
What files/references are relevant?
How do we know it is finished?
```

Keep the board concise, actionable, and machine-readable.
