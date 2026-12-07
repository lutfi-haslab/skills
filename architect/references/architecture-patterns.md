# Stack Architecture Patterns & Canonical Project Trees

Load only the section(s) matching the repository you are designing for. Always defer to the repository's own `AGENTS.md` / `CLAUDE.md` if it specifies stricter rules.

## 1. Go — Backend & Systems
- Define small consumer-side interfaces (`io.Reader`-style); accept interfaces, return concrete structs.
- Pass `context.Context` as the first parameter on all I/O, DB, and RPC boundaries.
- Keep domain/service logic decoupled from transport (`http`/`grpc`) and storage adapters.

```text
<service>/
├── cmd/<service>/
│   └── main.go                  # Wiring, config, graceful shutdown
├── internal/
│   ├── domain/                  # Pure entities, value objects, domain errors
│   ├── service/                 # Use cases + consumer-defined repo interfaces
│   ├── transport/
│   │   ├── http/                # Handlers, middleware, request/response DTOs
│   │   └── grpc/                # Protobuf server adapters
│   └── store/
│       └── postgres/            # SQL/repository implementations
├── pkg/                         # Only genuinely reusable, zero-internal packages
├── migrations/                  # Expand-and-contract SQL migrations
└── go.mod
```

## 2. Go — Desktop (Wails & Native MyGO)
- Treat Go <-> Frontend (Wails) or Go <-> Native UI (MyGO) as an explicit **IPC boundary**: flat, versionable DTOs and typed errors; domain/state orchestration lives in Go.
- Never block the UI thread; stream async progress over events/channels and cancel workers on window close.

```text
<desktop-app>/
├── main.go                      # App bootstrap, window lifecycle, DI
├── internal/
│   ├── ipc/                     # Bound Wails methods / MyGO bridge DTOs & handlers
│   ├── domain/                  # Core models, state machine, invariants
│   ├── service/                 # Background workers, sync, local jobs
│   └── infra/                   # SQLite, OS keychain, filesystem, HTTP/RPC clients
├── frontend/                    # (Wails) Web UI + generated wailsjs/ bindings
│   └── src/
│       ├── features/<feature>/
│       └── lib/ipc.ts           # Typed wrapper around Wails bindings
└── ui/                          # (Native MyGO) Native windows, views, event dispatchers
```

## 3. Blockchain & Smart Contracts (Foundry + Go Indexer)
- Separate immutable core state/invariants from peripheral adapters; keep storage layouts strictly append-only for upgradeable proxies.
- Enforce Checks-Effects-Interactions (CEI), explicit access control, nonce/chainId replay protection, and event emission for off-chain indexers.

```text
<protocol>/
├── contracts/
│   ├── src/
│   │   ├── core/                # Minimal, audited state & invariant contracts
│   │   ├── interfaces/          # Stable external ABIs / traits
│   │   ├── libraries/           # Pure math, encoding, signature verification
│   │   └── adapters/            # Swappable integrations / periphery
│   ├── script/                  # Deterministic deploy & upgrade scripts
│   └── test/
│       ├── unit/                # Deterministic behavior & revert tests
│       └── invariant/           # Fuzz & stateful invariant suites
└── indexer/                     # Optional Go off-chain listener (reorg-safe)
    ├── cmd/indexer/main.go
    └── internal/{rpc,decoder,store}/
```

## 4. Mobile — Swift / SwiftUI (`inagov-ios` & Native Ports)
- Keep shared infra in `Core/`, shared domain types in `Models/` and `Services/`, and isolate each feature inside `Modules/<Feature>/`.
- Enforce `@MainActor` isolation for UI state and structured Swift concurrency cancellation.

```text
<AppName>/
├── App/                         # App entry, RootCoordinator, DIContainer
├── Core/
│   ├── Network/                 # API client, interceptors, token refresh
│   ├── Navigation/              # Router, deep links, route enums
│   ├── Theme/                   # IDDS tokens, typography, spacing
│   ├── Components/              # Reusable UI primitives
│   └── Presentation/            # Base view states, formatters, modifiers
├── Models/                      # Shared Codable/domain models
├── Services/                    # Shared repositories & platform services
└── Modules/
    └── <Feature>/
        ├── Views/               # Pure SwiftUI views
        ├── ViewModels/          # @MainActor Observable state & intents
        └── Components/          # Feature-local subviews
```

## 5. Mobile — React Native
- Isolate feature modules into `data/`, `presentation/`, and `router/` layers; keep server state in TanStack Query and app state in Redux/local state without duplicating sources of truth.

```text
src/
├── core/                        # API client, theme/IDDS tokens, storage, config
├── components/                  # Shared UI primitives
└── modules/
    └── <Feature>/
        ├── data/                # API endpoints, DTO mappers, query hooks
        ├── presentation/
        │   ├── screens/         # Screen containers
        │   ├── components/      # Feature-scoped UI components
        │   └── hooks/           # Local UI/form hooks
        └── router/              # Typed stack/param definitions
```

## 6. C / Rust — Compilers, Runtimes & FFI
- Isolate `unsafe` / FFI shims behind minimal safe wrappers with explicit length/bounds parameters and clear memory ownership (arena vs. caller-owned).
- Keep files modular (`<= 400` lines/file where enforced) and zero raw `extern fn` leakage into high-level app/showcase layers.

```text
<workspace>/
├── compiler/                    # (Rust) Workspace crates
│   ├── lexer/
│   ├── parser/
│   ├── typechecker/
│   ├── backend/                 # Codegen with strict escaping/sanitization
│   └── cli/                     # Toolchain, deps, lockfile, hardening flags
├── runtime/
│   └── csrc/                    # Bounds-checked C runtime & arena allocators
├── libs/
│   └── <pkg>/
│       ├── src/                 # Safe high-level wrappers
│       └── csrc/                # Isolated FFI shims
├── tests/
│   ├── security/                # PoC regression suite (fail-before, pass-after)
│   └── fuzz/                    # Parser/protocol fuzz targets
└── scripts/
    ├── check_arch.sh            # Modularity & boundary gate
    └── check_sec.sh             # ASan/UBSan + security regression gate
```
