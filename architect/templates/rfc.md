# RFC: <Short Descriptive Title>

- **Status**: Draft | In Review | Approved | Superseded
- **Author**: <Name>
- **Date**: <YYYY-MM-DD>
- **Door Classification**: Two-Way Door | One-Way Door
- **Affected Surfaces**: <Go Backend / Wails / MyGO / Blockchain / Mobile / Web / C-Rust>

## 1. Context & Problem
<Why we need this change now, grounded in current codebase constraints or links to Kanban/ADR.>

## 2. Goals & Non-Goals
- **Goals**: <What success looks like>
- **Non-Goals**: <Explicitly out of scope>

## 3. Proposed Design

### Caller-First Usage
```text
<5–10 lines showing how callers consume the new API, interface, IPC, or contract>
```

### Proposed Project / Module Tree
```text
<Exact directory and file layout for the new/modified modules>
```

### Data Shapes & State Transitions
- <Core structs, types, enums, DB schemas, or storage slots>
- <Allowed state transitions and invariants>

### Module Boundaries & Contracts
- <Public interface/API/IPC/ABI surface vs. hidden internals>

## 4. Failure Modes, Concurrency & Trust Boundaries
- **Ownership & Lifecycle**: <Who owns goroutines, connections, arenas, or UI state>
- **Failure & Retry Behavior**: <Timeouts, cancellation, idempotency, partial failures>
- **Security / Trust Boundary**: <Untrusted inputs, authz, replay/reentrancy, FFI bounds>

## 5. Alternatives Considered
| Option | Summary | Pros | Cons / Operational Trade-offs |
|---|---|---|---|
| **Option A (Chosen)** | <Brief> | <Pros> | <Cons> |
| **Option B** | <Brief> | <Pros> | <Cons> |

## 6. One-Way-Door Migration & Rollback Plan
- <Expand-and-contract steps, feature flags, backward compatibility, or N/A if two-way door>

## 7. Verification Gate
- `<Exact test, race, fuzz, lint, or build commands that prove the design works>`
