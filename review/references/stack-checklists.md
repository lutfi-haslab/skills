# Stack-Specific Review Checklists

Apply only the sections relevant to files modified in the diff.

## Golang — Backend & Systems
- **Context & lifecycle**: `context.Context` propagated through I/O, DB, and RPC calls; goroutines have clear stop conditions (no leaked goroutines or unclosed channels/tickers).
- **Concurrency**: Shared state protected by mutex/atomics or owned by a single goroutine; verify `go test -race ./...` compatibility.
- **Errors**: Errors checked and wrapped with context (`%w` where callers inspect with `errors.Is`/`errors.As`); no swallowed errors or panics in request paths.
- **Resources & I/O**: `defer` cleanup for files, HTTP response bodies, DB rows/txs; bounded timeouts on HTTP/gRPC/DB clients.

## Golang — Desktop (Wails & Native MyGO)
- **IPC / binding boundary (Wails)**: Go-to-JS bound methods validate untrusted frontend inputs, return serializable structs/errors cleanly, and never block the UI event loop with long synchronous I/O.
- **Native UI thread safety (MyGO / native bindings)**: UI mutations happen on the main/UI thread; background workers communicate safely via channels/dispatchers and clean up on window close.
- **Packaging & OS paths**: Cross-OS path handling (`filepath.Join`), user config/data directories, and graceful shutdown/cleanup of child processes or local sockets.

## Blockchain & Smart Contracts
- **Access control & trust**: Every privileged function gated explicitly; zero-address and role-transfer checks in place.
- **State & reentrancy**: Checks-Effects-Interactions (CEI) pattern enforced; external calls audited for reentrancy, return-value handling, and gas griefing.
- **Math & determinism**: Precision loss/rounding direction favors protocol safety; no unsafe casts, unchecked overflows, or block-timestamp manipulation assumptions.
- **Replay, ordering & upgradeability**: Nonce/chainId/domain separation for signatures; storage layout append-only for upgradeable proxies; events emitted for all critical state changes.
- **Off-chain indexers / RPC**: Handles chain reorgs, finalized vs. latest block tags, idempotent retries, and nonce management.

## Systems & Full-Stack
- **API & DB contracts**: Backward-compatible schema/payload changes (expand-and-contract for one-way doors); idempotency keys on mutating endpoints.
- **Observability & failure modes**: Structured errors, bounded retries with backoff, no N+1 queries or unbounded memory buffering.

## C / Rust / Offensive Security (Compiler, Runtime & FFI)
- **Rust**: No `unwrap()`/`expect()` in production paths (propagate with `?` / typed errors); justify every `unsafe` block with an explicit safety invariant; avoid holding `MutexGuard` across `.await`; verify `cargo test` and `cargo clippy`.
- **Memory & UB safety**: Bounds checks on slices/buffers, integer overflow/underflow checks, no use-after-free or dangling pointers across FFI boundaries; verify with `ASan`/`UBSan` or `miri` where applicable.
- **Input & command boundaries**: Zero shell/command injection (use `execve`/arg arrays, never raw shell interpolation), canonicalize and jail file paths against path traversal.
- **Cryptography & secrets**: Constant-time comparisons for MACs/signatures/tokens, zeroize sensitive key material, CSPRNG only.

## Web Frontend (Vite, React, TypeScript)
- **TypeScript**: Strict typing (`noImplicitAny`, discriminated unions over loose `string`/`any`); validate external API/env payloads at boundaries.
- **React & State**: Clean `useEffect` dependencies and cleanup (abort controllers, timers, listeners); avoid derived state in effects; keep server state in TanStack Query/fetchers rather than duplicating in global stores.
- **Vite & Security**: Never expose secrets in `VITE_*` env vars (they are bundled client-side); sanitize any raw HTML (`dangerouslySetInnerHTML`); check bundle/chunk impact for heavy imports.

## Database & Migrations (PostgreSQL, SQLite, Redis)
- **Migrations**: Expand-and-contract for one-way-door schema changes; avoid long table locks on large tables (`CONCURRENTLY` where supported).
- **Queries & Transactions**: Parameterized queries only (zero SQL interpolation), bounded transactions, no N+1 queries in loops.

## Mobile (React Native, Swift/SwiftUI, Jetpack Compose) & IDDS
- **React Native**: Clean `data/` / `presentation/` / `router/` separation; server state in TanStack Query, app state in Redux/local state; typed navigation params.
- **Swift / SwiftUI**: Idiomatic Swift concurrency (`@MainActor` for UI updates, structured cancellation, no retain cycles in closures); behavior ported cleanly without React-style anti-patterns.
- **IDDS**: Semantic/brand tokens (`inagov`, `inapas`, `inaku`, `bgn`, `bkn`, `lan`, `panrb`) used instead of hardcoded hex colors, spacing, or font sizes.
