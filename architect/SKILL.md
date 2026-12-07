---
name: architect
description: "Design data shapes, deep module boundaries, caller-first contracts, project folder trees, failure/trust boundaries, and technical RFCs before writing implementation code. Use when starting a new feature/service, planning a DB/protocol migration, designing Wails/MyGO IPC or smart contract ABIs, or when technical consensus is needed."
disable-model-invocation: true
---

# Architect

Design the system shape, folder layout, contracts, and trade-offs before writing implementation code. Good architecture makes invalid states unrepresentable and hides complexity behind small, stable interfaces.

## Non-Negotiable Guardrail
- **Design-Only (No Production Code)**: Never edit production source files during `/architect`. Output only type/interface sketches, proposed directory trees, caller examples, diagrams, or an RFC (`docs/rfc/<slug>.md`), then stop for approval before handing off to `/lutfi-mode`.

## Boundary with Sibling Skills
- **`/interrogate`** = clarify the **problem space** (goals, non-goals, ambiguous requirements). If requirements are still fuzzy when `/architect` starts, stop and ask 1–3 sharp questions or bounce to `/interrogate`.
- **`/architect`** = design the **solution space** (data shapes, project tree, seams, contracts, alternatives, migration plan) from a clear goal.
- **`/change-request`** = handle **mid-flight or post-spec scope changes** and formal multi-workstream CRs on an existing system.

## 1. Inspect Repo Context First
Before proposing a design, read existing repo conventions if present:
- `AGENTS.md` / `CLAUDE.md`, `GLOSSARY.md`, `docs/adr/`, and existing interfaces.
- Task tracking in `.kanban/kanban.md`, `docs/KANBAN.md`, or `.forge/board_tasks.json`.
- Load `references/architecture-patterns.md` for the stack(s) touched by this design (includes canonical project trees).

## 2. Pick the Mode

### A. RFC Mode (Major / Cross-Cutting / High-Risk)
Use when the change spans multiple services/platforms, introduces a new dependency or protocol, migrates storage/schemas, or needs technical consensus before coding:
1. Fill out `templates/rfc.md` (save to `docs/rfc/<slug>.md` if the repo uses `docs/rfc/`, otherwise present inline).
2. Compare **at least two concrete alternatives** with explicit pros, cons, and operational trade-offs.

### B. Local Design Mode (Single Feature / Module)
Use when scoping a single feature or refactoring a module:
1. **Caller-First Usage**: Write 5–10 lines showing how the calling code will actually consume the new function, Go interface, Wails/MyGO IPC binding, or Solidity contract before finalizing the signature.
2. **Data Shapes & State Transitions**: Define structs, types, enums, DB tables, and valid state transitions so invalid states are unrepresentable.
3. **Proposed Project / Module Tree**: Show the exact file/folder placement matching `references/architecture-patterns.md` (or the repo's existing layout).
4. **Deep Modules & Seams**: Keep the public API small and predictable; encapsulate retries, caching, validation, and concurrency inside the module.
5. **Failure Modes, Ownership & Trust Boundaries**: Explicitly state who owns state/goroutine lifecycles, timeout/cancellation rules, idempotency, and untrusted input boundaries (IPC, RPC, on-chain callers, FFI).

## 3. One-Way-Door & Blast-Radius Audit
Classify irreversibility before finalizing:
- **Two-way door**: Internal refactor, local UI state, isolated helper—safe to iterate.
- **One-way door**: On-chain contract/storage layout, destructive DB migration, public wire/API/IPC format, auth/crypto scheme. Must include an **expand-and-contract** migration or rollback plan.

## 4. Exit Criteria & Handoff
1. Output the locked **Caller Usage**, **Proposed Project / Module Tree**, **Data Shapes & Contracts**, **Key Invariants & Failure Modes**, and **Verification Gate** (exact test/build/race/fuzz commands).
2. Hand off to `/lutfi-mode` for implementation, or `/change-request` if formal stakeholder/scope approval is required.
