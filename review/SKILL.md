---
name: review
description: "Evidence-based, two-axis code and PR review (Spec/Kanban fit + Engineering/Security quality) with domain checklists for Go (Backend, Wails, Native MyGO), Systems, Blockchain, React Native, Swift, and IDDS."
disable-model-invocation: true
---

# Review

Deliver a ruthless, signal-only review modeled on **Matt Pocock's two-axis review** (Spec vs. Standards) and **Poteto Stack's `/interrogate` & `/no-comments`** (prove every finding; strip slop).

## 1. Establish Scope & Source of Truth
1. Inspect the exact diff range before judging:
   - Branch/PR: `git diff <base>...HEAD` and `git log --oneline <base>..HEAD`
   - Working tree: `git diff` and `git status -s`
2. Gather the governing intent:
   - Check `.kanban/kanban.md`, PR description, linked issue, or `docs/agents/issue-tracker.md` (if present).
   - Check `GLOSSARY.md` / `docs/adr/` if present.
   - If no spec exists, note that explicitly and review against commit intent and codebase conventions.

## 2. Run a Two-Axis Audit
Keep these two axes strictly separate (run as parallel read-only subagents if supported):

### Axis A — Spec, Behavior & Blast Radius
- Does the diff satisfy every acceptance criterion and edge case?
- What is the **blast radius**? Verify all callers of modified functions, APIs, IPC bindings, shared types, or contract ABIs.
- Classify merge danger: **Two-way door** (safe to revert) vs. **One-way door** (schema, on-chain deploy, breaking wire format).

### Axis B — Engineering, Concurrency, Security & Hygiene
- **Architecture**: Deep modules vs. leaky abstractions; clean seams; minimal reader load.
- **Correctness**: Error paths, timeouts, cancellation, race conditions, resource cleanup, determinism.
- **Diff & comment hygiene**: Flag dead code, leftover logs, comments that restate the code (keep only *why* or external-constraint comments), and unrelated edits.
- **Verification**: Are the new behaviors and regressions actually tested?

## 3. Load Stack-Specific Checklists
Read `references/stack-checklists.md` and apply **only** the sections matching the languages/frameworks touched in the diff:
- **Golang (Backend, Wails, Native MyGO)**
- **C / Rust / Offensive Security (Compiler, Runtime & FFI)**
- **Web Frontend (Vite, React, TypeScript)**
- **Database & Migrations (PostgreSQL, SQLite, Redis)**
- **Blockchain & Smart Contracts**
- **Systems & Full-Stack**
- **Mobile (React Native, Swift/SwiftUI, Compose) & IDDS**

## 4. Proof-Only & Severity Rules
- **Every finding must cite `file:line` and a concrete failure path, violated invariant, or broken contract.** Drop speculative preferences.
- **Severity**:
  - `Blocker`: Data loss, security/auth bypass, race/deadlock, broken contract, failing/missing critical test, or unguarded one-way-door migration.
  - `Major`: Missing edge case, leaky abstraction, swallowed error, or spec mismatch that degrades reliability.
  - `Minor`: Localized clarity, naming, or hygiene issue. If a nit belongs in a linter (`golangci-lint`, `eslint`, `swiftlint`, `slither`), suggest adding the rule once instead of spamming comments.
- Pair every `Blocker` or `Major` issue with the smallest clean fix.
- **Verification gate**: Never issue `Approve` if required tests/builds were not run or failed (unless explicitly requested as a static-only review, which must be stated).

## 5. Output Format
- **Verdict**: `Approve` | `Approve with nits` | `Request changes`
- **Merge Danger**: `Two-way door` | `One-way door` (+ brief blast-radius note)
- **Findings** (grouped by `Blocker`, `Major`, `Minor`; omit empty sections):
  - `[Severity] path/to/file:line — <Concrete issue, impact, and smallest fix>`
- **Spec / Kanban Coverage**: Met / Partial / Missing acceptance criteria.
- **Verification Observed**: Exact commands/tests run vs. not run.
