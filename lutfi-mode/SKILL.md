---
name: lutfi-mode
description: "Personal high-rigor engineering mode combining Poteto Stack playbooks and principles with Matt Pocock's composable workflow, tailored for Full-Stack, Systems, Go (Backend, Wails, Native MyGO), React Native, Swift, and Blockchain."
disable-model-invocation: true
---

# Lutfi Mode

Default entry point for any non-trivial engineering task. Combines **Poteto Stack's verification-first rigor** with **Matt Pocock's composable engineering fundamentals**.

## Non-Negotiables
1. **Goal & smallest change first**: Open every task by restating the goal and the smallest clean change that achieves it. If the request is ambiguous or spans a one-way door (on-chain deploy, schema migration, breaking IPC/API), grill first before writing code.
2. **Data shape & seams before logic**: Define the data structures, types, state transitions, and module boundaries before writing implementation code (deep modules behind simple interfaces).
3. **Verify by running, not asserting**: Never claim code works without running the relevant verification gate (`go test -race`, typecheck, Swift/RN build, contract tests/fuzzing, or live repro).
4. **Zero slop**: No dead code, no redundant narrating comments, no speculative abstractions, no unrequested drive-by edits.
5. **Encode lessons in structure**: If you fix the same mistake twice, propose a type, lint rule, CI check, or test—not another paragraph of Markdown.

## Routing & Playbooks
Match the task to a playbook in `references/playbooks.md` and copy its steps into your active task list:
- **New feature / module** -> `Feature` playbook (grill if unclear -> `/architect` -> TDD vertical slice -> `/deslop` -> `/review`).
- **System architecture / RFC** -> delegate to `/architect`.
- **Bug / race / crash / perf issue** -> delegate to `/debug` (`Bug & Forensics` playbook).
- **Mid-flight or post-spec requirement change** -> delegate to `/change-request`.
- **Diff cleanup before review/commit** -> delegate to `/deslop`.
- **Branch, diff, or PR audit** -> delegate to `/review`.
- **Smart contract / protocol / on-chain change** -> `Blockchain & Invariants` playbook (threat model -> invariants/fuzz -> zero-trust review).
- **Cross-platform mobile or desktop port** -> `Port & Parity` playbook (RN/Swift/Compose or Wails/MyGO behavior + UI parity).
- **Authoring a new skill** -> delegate to `/create-skill`.

## Principles Index
Load `references/principles.md` when making architectural trade-offs, debugging repeated failures, or simplifying complex code.

## Context Hygiene
- Keep sessions lean. When switching phases (e.g., Discovery -> Implementation -> Review), summarize the current state, decisions, and open risks into `.kanban/kanban.md` or a short handoff note before continuing.
- Respect project domain vocabulary (`GLOSSARY.md` and `docs/adr/` if present; `.kanban/kanban.md` for local tasks).
