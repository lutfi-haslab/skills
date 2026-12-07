---
name: change-request
description: "Execute a mid-flight or post-spec Change Request (CR): grill ambiguities, audit blast radius and one-way-door risks across Go, Systems, Mobile, and Blockchain, update Kanban/ADRs, apply the minimal diff, and verify."
disable-model-invocation: true
---

# Change Request

Handle a requirement, architecture, or design Change Request (CR) end-to-end without silent regressions or spec drift.

## 1. Grill & Lock the Scope Delta
Restate the CR in three tight bullets before touching code:
- **What changes**: Exact new or modified behavior.
- **What stays invariant**: Flows, contracts, or guarantees that must NOT break.
- **Out of scope**: Adjacent changes explicitly deferred.

If any branch of the CR is ambiguous (edge cases, backward compatibility, migration path, or sibling-platform parity), ask 1–3 concise, targeted questions and wait for answers before editing code.

## 2. Blast-Radius & Door Audit
Inspect the codebase and map every impacted surface:
1. **Callers & contracts**: Shared Go packages/interfaces, API/gRPC/Wails IPC schemas, DB migrations, smart contract ABIs/storage layouts, or mobile navigation/state types.
2. **Cross-platform & design impact**: Check whether Web, React Native, Swift, Jetpack Compose, Desktop (Wails/MyGO), or IDDS tokens require synchronized updates.
3. **Door classification**:
   - **Low (two-way door)**: Local UI or isolated logic change; easily reversible.
   - **Medium**: Shared contract, Wails IPC binding, API payload, or multi-module state change.
   - **High (one-way door)**: On-chain contract/storage change, destructive DB migration, auth/crypto change, or public protocol break.

Pause for explicit user confirmation before editing code on **Medium** or **High** risk CRs.

## 3. Update Source of Truth First
- Update `.kanban/kanban.md` (if present) with the CR card, updated acceptance criteria, and link to the parent task.
- Update affected specs, `GLOSSARY.md` terms, or `docs/adr/` entries so `/review` judges against the updated truth.

## 4. Implement the Minimal Clean Diff
- Prefer replacing or simplifying existing logic over bolting on extra conditionals or compatibility shims (unless a phased migration is required).
- Keep the diff strictly scoped to the CR.
- Add or update tests covering **both** the new behavior and the preserved invariants.

## 5. Verify & Deliver CR Handoff
1. Run the appropriate verification gates for every touched stack (`go test -race ./...`, contract unit/fuzz tests, typecheck/lint, mobile/desktop build). Never report unrun checks as passing.
2. For **Medium** or **High** risk CRs, document a concrete rollback or forward-migration plan (feature flag, reverse migration, or contract versioning).
3. Fill out `templates/cr-summary.md` as a concise handoff ready for a PR description or stakeholder update.
4. Recommend running `/review` before merging.
