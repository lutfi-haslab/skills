# Playbooks

Pick one playbook at task start and follow its steps in order.

## 1. Feature
1. Clarify ambiguous requirements and lock acceptance criteria (update `.kanban/kanban.md` if used).
2. Define core data shapes, interfaces, and module seams.
3. Implement one vertical slice at a time with tests (red -> green -> refactor where local tests are cheap).
4. Run stack verification (typecheck, lint, `go test -race`, build, or UI check).
5. Run `/review` on the final diff.

## 2. Bug & Forensics
1. Reproduce the bug reliably (failing test, minimal script, trace, or `-race` output).
2. Minimize and root-cause from observed runtime evidence—do not guess.
3. Fix the root cause with the smallest clean diff.
4. Keep the regression test and verify all checks pass.

## 3. Blockchain & Invariants
1. State trust boundaries, actors, and one-way-door risks (upgradability, storage layout, funds flow).
2. List critical invariants (conservation of value, access control, nonce/replay safety, bounded loops).
3. Implement minimal contract/protocol logic with explicit revert reasons and events.
4. Write unit + fuzz/invariant tests covering adversarial paths and boundary values.
5. Run static analysis/tests and `/review` with the Blockchain checklist before any deploy.

## 4. Port & Parity (RN / Swift / Compose / Wails / MyGO)
1. Treat the source app as the **behavioral reference**, the target codebase as the **architectural reference**, and IDDS/design tokens as the **visual reference**.
2. Map state, navigation, concurrency, and IPC boundaries idiomatically (never port React patterns literally into Swift, Compose, or Go).
3. Verify behavioral, accessibility, and visual parity against the source flow.
4. Run `/review`.
