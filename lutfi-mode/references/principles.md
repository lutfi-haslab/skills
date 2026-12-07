# Engineering Principles

Adapted from Poteto Stack (`pstack`) and Matt Pocock's engineering fundamentals for polyglot systems work.

1. **Laziness Protocol (Smallest Clean Change)**: Bias toward deletion and the smallest diff that solves the root cause.
2. **Data Shape First (Foundational Thinking)**: Get types, structs, ownership, and concurrency boundaries right before writing logic—especially in Go, Swift, and smart contracts.
3. **Deep Modules**: Hide complexity behind a small, testable interface at a clean seam; collapse one-caller pass-through wrappers.
4. **Subtract Before You Add**: Remove dead code, stale flags, and redundant validators before building on top.
5. **Attack the Premise**: If two fixes sharing an assumption fail the same check, stop patching—write down the assumption and test it directly.
6. **One-Way vs. Two-Way Doors**: Move fast on reversible changes; pause, grill, and require explicit confirmation on irreversible ones (mainnet deploys, storage layouts, breaking migrations, public APIs).
7. **Proof Over Prose**: A failing-then-passing test, race-free run, benchmark delta, or build output beats a confident explanation every time.
8. **Shared Domain Language**: Use the repo's exact domain terms (`GLOSSARY.md` / ADRs) across code, commits, and PRs.
