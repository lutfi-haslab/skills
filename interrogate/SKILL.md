---
name: interrogate
description: "Stress-test a plan, architecture, or requirement before writing code: surface hidden assumptions, one-way-door risks, and edge cases across Go, Systems, Mobile, and Blockchain."
disable-model-invocation: true
---

# Interrogate

Relentlessly stress-test a plan or requirement until every ambiguity, hidden assumption, and one-way-door risk is resolved.

## 1. Read Context Before Asking
- Inspect relevant files, `.kanban/kanban.md`, `GLOSSARY.md`, or `docs/adr/` first.
- Never ask questions the codebase already answers.

## 2. Interrogate the Design Space
Walk each unresolved branch one at a time (1–3 concise questions per turn):
1. **Goal & Non-Goals**: What is the smallest useful outcome, and what is explicitly out of scope?
2. **Data Shape & Contracts**: What are the exact types, IPC/API schemas, DB migrations, or smart contract ABIs?
3. **One-Way Doors & Failure Modes**: What cannot be easily reverted (on-chain state, destructive schema changes, public protocol breaks)? What happens on timeout, race, or partial failure?
4. **Cross-Platform Parity**: Does this require synchronized changes in Go/Wails/MyGO, React Native, Swift, Compose, or IDDS?

## 3. Lock & Hand Off
Once all branches are resolved, output a tight **Locked Spec**:
- **Goal** (1 sentence)
- **Invariants & Contracts** (bullet list)
- **Verification Gate** (exact test/build command)
- Recommend next step: implement via `/lutfi-mode` or update `.kanban/kanban.md`.
