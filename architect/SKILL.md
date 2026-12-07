---
name: architect
description: "Design data shapes, deep module boundaries, system contracts, and technical RFCs before writing implementation code. Use when starting a new feature/service, planning a database or protocol migration, designing Wails/MyGO IPC or smart contract ABIs, or when technical consensus is needed before execution."
disable-model-invocation: true
---

# Architect

Design the system shape, contracts, and trade-offs **before** writing implementation code. A good architecture makes invalid states unrepresentable and hides complexity behind small, stable interfaces.

## When to Use vs. When NOT to Use
- **Use `/architect`** during planning or early technical exploration: new modules, cross-service boundaries, DB/storage migrations, Wails/MyGO IPC schemas, or smart contract ABI/storage layouts.
- **Do NOT use `/architect` for mid-flight scope or schedule changes** on a running system—use `/change-request` for formal scope/impact approval.

## 1. Pick the Mode
### A. RFC Mode (Major / Cross-Cutting / High-Risk)
Use when the change affects multiple services, introduces a new dependency/protocol, migrates storage, or needs team consensus before coding.
1. Inspect existing `docs/adr/`, `GLOSSARY.md`, `.kanban/kanban.md`, and current interfaces.
2. Fill out `templates/rfc.md` (save to `docs/rfc/<slug>.md` if the repo uses `docs/rfc/`, otherwise output inline).
3. Explicitly compare at least **two alternatives** with concrete pros, cons, and operational trade-offs.

### B. Local Design Mode (Single Feature / Module)
Use when scoping a single feature or refactoring an existing module:
1. **Data Shape & State Transitions**: Define structs, types, enums, DB tables, and valid state transitions first.
2. **Contracts & Seams**: Lock function signatures, Go interfaces, API/gRPC payloads, Wails IPC bindings, or Solidity interfaces.
3. **Deep Modules**: Keep the public API small and predictable; encapsulate retries, caching, validation, and concurrency inside the module.

## 2. One-Way-Door & Blast-Radius Audit
Before finalizing any design, classify irreversibility:
- **Two-way door**: Internal refactor, local UI state, isolated helper—safe to iterate.
- **One-way door**: On-chain contract/storage layout, destructive DB migration, public wire/API format, auth/crypto scheme. Require an **expand-and-contract** migration plan.

## 3. Exit Criteria & Handoff
- Output the locked **Data Shapes**, **Module Boundaries**, **Key Invariants**, and **Verification Gate** (exact test/build commands).
- Hand off to `/lutfi-mode` for implementation, or `/change-request` if formal stakeholder/scope approval is needed.
