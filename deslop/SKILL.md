---
name: deslop
description: "Strip AI slop from a git diff or modified files before review or commit: remove dead code, unused imports, leftover debug logs, speculative abstractions, and redundant narrating comments."
disable-model-invocation: true
---

# Deslop

Clean the working diff so a senior engineer can review it with zero noise. Every line in the final diff should earn its place.

## 1. Inspect Scope
- Run `git status -s` and `git diff` (or `git diff --cached` if staged).
- Focus **only** on files touched by the current task—do not make unrelated drive-by edits to untouched files.

## 2. Remove Slop Systematically
1. **Dead Code & Unused Symbols**: Delete unused imports, variables, private helpers, unreachable branches, and commented-out code blocks.
2. **Leftover Debug Artifacts**: Remove temporary `fmt.Println`, `log.Printf`, `console.log`, `print()`, or test-only flags left behind during investigation.
3. **Redundant Narrating Comments**:
   - **Delete** comments that restate *what* the code does (e.g., `// increment counter`, `// return error if nil`).
   - **Keep** comments that explain *why* a non-obvious decision was made, external constraints, protocol invariants, or workarounds with links/tickets.
4. **Speculative Abstractions**: Inline single-use wrappers, premature interfaces, or over-engineered generics that add indirection without clarity.
5. **Diff Hygiene**: Check for accidental formatting churn, unintended file permission changes, or `.DS_Store` / build artifacts.

## 3. Re-Verify After Cleanup
- Removing "unused" code or imports can occasionally break build tags, reflection, or tests.
- Always re-run the relevant check (`go test ./...`, `tsc`, `eslint`, `swiftlint`, etc.) after cleaning up, then proceed to `/review` or `/commit`.
