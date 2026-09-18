# <Project> Kanban

**Project:** <project name>
**Goal:** <short project goal>

**References:**
- `README.md`
- `docs/`

---

## Kanban Board Overview

```mermaid
kanban
  Backlog
    [TASK-001] Example backlog task
  To Do
    [TASK-002] Example ready task
  In Progress
    [TASK-003] Example active task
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
| **TASK-001** | Example backlog task | `src/` | Low | Needs initial scoping |

### 📝 To Do

| Task ID | Work Item | Scope / Files Affected | Priority | Dependencies / Notes |
| :------ | :-------- | :--------------------- | :------: | :------------------- |
| **TASK-002** | Example ready task | `src/` | Medium | Ready to implement |

### 🚧 In Progress

| Task ID | Work Item | Scope / Files Affected | Owner | Status |
| :------ | :-------- | :--------------------- | :---- | :----- |
| **TASK-003** | Example active task | `src/` | Agent | IN_PROGRESS |

### 🚫 Blocked

| Task ID | Work Item | Blocker | Required Action | Status |
| :------ | :-------- | :------ | :-------------- | :----: |
| **TASK-004** | Example blocked task | Missing API specification | Clarify contract with team | BLOCKED |

### ✅ Done

| Task ID | Work Item | Completed Scope | Evidence |
| :------ | :-------- | :-------------- | :------- |
| **TASK-005** | Example completed task | Initial scaffold and configuration | Unit tests passing, config validated |

---

## Verification & Quality Gates

- [ ] All relevant test suites pass (`npm test`, `pytest`, `cargo test`, etc.)
- [ ] Linting and type checking clean (`npm run lint`, `tsc`, etc.)
- [ ] No regression introduced to existing features
- [ ] Factual evidence documented for completed tasks
