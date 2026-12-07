---
name: debug
description: "Repro-first debugging and root-cause forensics for bugs, race conditions, panics, memory leaks, UI glitches, and performance regressions across Go (Backend, Wails, MyGO), React Native, Swift, and Blockchain."
disable-model-invocation: true
---

# Debug

Fix bugs by **proving the root cause first**. Never guess-and-patch, silence errors, or ship a fix without a regression test.

## 1. Gather Context & Reproduce First
Before editing any production code, establish a minimal, deterministic reproduction:
- **Go Backend / Systems**: Write a failing `go test` or CLI repro; for concurrency/races, run `go test -race ./...` and capture the exact stack trace or race detector output.
- **Wails / Native MyGO**: Reproduce the IPC call, UI thread deadlock, or lifecycle/window-close leak with exact steps and logs.
- **Blockchain / Smart Contracts**: Write a failing unit/fuzz test (Foundry/Hardhat) showing the violated invariant or unexpected revert.
- **Mobile (React Native / Swift)**: Capture the exact state, navigation params, or async race (`@MainActor` / TanStack Query) that triggers the crash or stale UI.
- **Performance Regressions**: Capture baseline latency, memory, or CPU profile (`pprof`, Instruments, React DevTools) before changing code.

## 2. Isolate & Trace Root Cause
1. Narrow the failure boundary using binary search (git bisect, targeted logging, or minimal test inputs).
2. Read the actual failing code path and its callers—verify assumptions about types, nil/zero values, timeouts, and cancellation (`context.Context`).
3. Distinguish **symptom** from **root cause** (e.g., adding a nil check hides why a pointer became nil upstream).

## 3. Fix & Lock with Regression Test
1. Apply the smallest clean fix at the root cause.
2. Convert your reproduction into a permanent regression test that fails without the fix and passes with it.
3. Clean up any temporary debug logs (or run `/deslop`).

## 4. Verification Gate
- Run the full relevant test suite (`go test -race ./...`, contract tests, typecheck, or mobile build).
- Report the **exact command run** and **observed output**—never claim a fix works from reading code alone.
