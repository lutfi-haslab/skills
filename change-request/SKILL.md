---
name: change-request
description: "Execute a mid-flight Quick Delta CR or a Formal Multi-Workstream Blueprint CR (CR-YYYY.MM-<DOMAIN>-<NN>): grill scope delta, audit blast radius & one-way-door risks across Go, C/Rust, Systems, Mobile, and Blockchain, update Kanban/board/ADRs, apply minimal diff, and verify."
disable-model-invocation: true
---

# Change Request

Handle a requirement, architecture, or security/hardening Change Request (CR) end-to-end without silent regressions or spec drift.

## Pick the Mode
- **Mode A — Quick Delta CR** (small/medium mid-sprint change): Follow Steps 1–5 below and output `templates/cr-summary.md`.
- **Mode B — Formal Blueprint CR (`CR-YYYY.MM-<DOMAIN>-<NN>`)** (large audit, architecture migration, or multi-module hardening): Draft/execute using `templates/cr-formal.md` (**Peran & Mandat**, **Aturan Ketat** with PoC fail-before/pass-after, **Workstream Berurutan `<DOMAIN>-01..NN`**, **Permanent Regression Gate**, and **Deliverable Akhir**).

## 1. Grill & Lock the Scope Delta
Restate the CR in three tight bullets before touching code:
- **What changes**: Exact new or modified behavior.
- **What stays invariant**: Flows, contracts, or guarantees that must NOT break.
- **Out of scope**: Adjacent changes explicitly deferred.

If any branch of the CR is ambiguous (edge cases, backward compatibility, migration path, or sibling-platform parity), ask 1–3 concise, targeted questions and wait for answers before editing code.

## 2. Blast-Radius & Door Audit
Inspect the codebase and map every impacted surface:
1. **Callers & contracts**: Shared Go/C/Rust packages, FFI boundaries, API/gRPC/Wails IPC schemas, DB migrations, smart contract ABIs/storage layouts, or mobile navigation/state types.
2. **Cross-platform & design impact**: Check whether Web, React Native, Swift, Jetpack Compose, Desktop (Wails/MyGO), or IDDS tokens require synchronized updates.
3. **Door classification**:
   - **Low (two-way door)**: Local UI or isolated logic change; easily reversible.
   - **Medium**: Shared contract, Wails IPC binding, API payload, or multi-module state change.
   - **High (one-way door)**: On-chain contract/storage change, destructive DB migration, auth/crypto change, or public protocol break.

Pause for explicit user confirmation before editing code on **Medium** or **High** risk CRs.

## 3. Update Source of Truth First
Auto-detect and update the repo's active tracking files:
- `.kanban/kanban.md`, `docs/KANBAN.md`, `docs/REPORT.md`, or `.forge/board_tasks.json` (whichever is present).
- Affected specs, `GLOSSARY.md` terms, or `docs/adr/` entries so `/review` judges against the updated truth.

## 4. Implement the Minimal Clean Diff
- Prefer replacing or simplifying existing logic over bolting on extra conditionals or compatibility shims (unless a phased migration is required).
- Keep the diff strictly scoped to the CR; add tests/PoCs covering **both** the new behavior and preserved invariants.

## 5. Verify & Deliver CR Handoff
1. Run verification gates for every touched stack (`go test -race ./...`, `cargo test`, ASan/UBSan, contract unit/fuzz tests, typecheck/lint, mobile/desktop build). Never report unrun checks as passing.
2. For **Medium** or **High** risk CRs, document a concrete rollback or forward-migration plan.
3. Fill out `templates/cr-summary.md` (Mode A) or `templates/cr-formal.md` (Mode B), then recommend `/review` before merging.
