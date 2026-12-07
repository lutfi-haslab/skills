---
name: interrogate
description: "Relentlessly stress-test a plan, feature request, or architecture before writing code: surface hidden assumptions, one-way-door risks, edge cases, and cross-platform parity gaps across Go, Systems, Mobile, and Blockchain."
disable-model-invocation: true
---

# Interrogate

Stress-test a plan or requirement until every ambiguity, hidden assumption, and one-way-door risk is resolved—**before** writing a single line of implementation code.

## 1. Read Context Before Asking
- Inspect relevant codebase files, `.kanban/kanban.md`, `GLOSSARY.md`, and `docs/adr/` first.
- **Never ask questions the codebase already answers** (e.g., existing types, router setup, DB engine, or token conventions).

## 2. Interrogate the Design Space (1–3 Questions Per Turn)
Walk through unresolved branches systematically, keeping questions concise and concrete:
1. **Goal & Non-Goals**: What is the smallest useful outcome? What is explicitly deferred or out of scope?
2. **Data Shape & Contracts**: What are the exact types, API/gRPC payloads, Wails/MyGO IPC bindings, DB schemas, or smart contract ABIs?
3. **Failure Modes & Edge Cases**: What happens on timeout, network drop, concurrent/race access, partial failure, or invalid input?
4. **One-Way Doors**: Does this involve irreversible actions (on-chain deploy/storage layout, destructive DB migration, public protocol break, auth/crypto change)?
5. **Cross-Platform & Design Parity**: Does this require synchronized updates across Go/Wails/MyGO, React Native, Swift, Jetpack Compose, or IDDS tokens?

## 3. Lock & Hand Off
Once all critical branches are resolved, output a tight **Locked Spec**:
- **Goal** (1 sentence)
- **Invariants & Contracts** (bullet list of what must hold true)
- **Out of Scope** (explicitly deferred items)
- **Verification Gate** (exact test/build command to prove completion)
- Recommend next step: `/architect` (if design/RFC needed), `/lutfi-mode` (to implement), or update `.kanban/kanban.md`.
