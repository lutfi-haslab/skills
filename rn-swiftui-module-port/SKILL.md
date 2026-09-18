---
name: rn-swiftui-module-port
description: Port React Native modules into the Project iOS SwiftUI architecture targeting iOS 17+, preserving user-visible behavior, navigation, state, accessibility, API behavior, and visual hierarchy. Use when implementing, planning, reviewing, or auditing an RN-to-SwiftUI module migration in the Project iOS project.
---

# React Native → Project SwiftUI Module Port (iOS 17+)

Port React Native modules into the native Project iOS application.

Treat:
* **React Native implementation as the behavioral reference**
* **Project iOS architecture as the architectural reference**
* **IDDS as the visual/design reference**
* **Existing iOS implementation as the integration reference**

The goal is **behavioral and visual parity**, not mechanical translation.

> **Port behavior, not React architecture.**

Do not recreate React hooks, Redux, Context, React Navigation, or component hierarchies mechanically in SwiftUI.

---

## Profile Source Map (Convention Reference)

For the supplied Profile audit, use these paths relative to the `hasdev/works` directory:

```text
RN:       master/src/modules/Profile
Assets:   master/src/assets
Icons:    master/node_modules/@tabler/icons/icons
iOS:      target-ios-project
Target:   target-ios-project/target-ios-project/Modules/Profile
Core:     target-ios-project/target-ios-project/Core/Theme/Idds + target-ios-project/target-ios-project/Core/Utils
Plan:     ../obsidian-docs/target-ios-project/Profil_plan.md
Tracker:  ../obsidian-docs/target-ios-project/Profil_tracker.md
```

For another module, retain this layout and replace only the module-specific paths. Record project-relative paths in its plan and tracker.

---

# 1. Platform Baseline: iOS 17.0+

The Project iOS target is:

> **iOS 17.0+**

Build all new code using modern iOS 17+ APIs and idiomatic SwiftUI patterns:

| Modern iOS 17+ Standard | Legacy / Deprecated Pattern (Do NOT Use) |
|---|---|
| `@Observable` macro | `ObservableObject` / `@Published` |
| `@State private var viewModel = ...` | `@StateObject private var viewModel = ...` |
| `@Bindable var viewModel = viewModel` | Passing individual `$viewModel.prop` or custom bindings |
| `NavigationStack(path:)` + typed routes | UIKit `UINavigationController` / imperative coordinators |
| `.navigationDestination(for:)` View modifiers | Standalone UIKit-style DestinationResolver classes |
| `.task` / `.task(id:)` | `.onAppear` launching manual `Task { ... }` |
| Composition Root DI (`AppContainer`) | Service `static let shared` singletons |
| `ContentUnavailableView` (or IDDS EmptyState) | Ad-hoc empty placeholder views |

Do NOT introduce iOS 16 compatibility abstractions (such as `ObservableObject`, `@Published`, or `@StateObject`) in newly ported code.

UIKit is permitted only when required by:
* Platform lifecycle boundaries (`AppDelegate` / `SceneDelegate`)
* System APIs without direct SwiftUI counterparts
* Intentional legacy bridges

Do not introduce UIKit merely because the RN implementation used imperative patterns.

---

# 2. Source and Target Mapping

Default project layout:

```text
master/
├── src/modules/
├── src/assets/
└── node_modules/@tabler/icons/

target-ios-project/
└── target-ios-project/
    ├── Core/
    │   ├── Constants/
    │   ├── Network/
    │   ├── Theme/
    │   │   └── Idds/
    │   └── Utils/
    ├── Models/
    ├── Modules/
    └── Resources/
```

For a feature:

```text
RN Source:
master/src/modules/<Feature>/

iOS Target:
target-ios-project/target-ios-project/Modules/<Feature>/

Assets:
master/src/assets/

Icons:
master/node_modules/@tabler/icons/icons/

Design System:
target-ios-project/target-ios-project/Core/Theme/Idds/

Core Utilities & DI:
target-ios-project/target-ios-project/Core/Utils/
```

Before implementing, inspect:
1. Complete RN feature folder and entry points
2. Direct imports and external packages
3. Screens and sub-screens
4. Components and sub-components
5. Hooks, selectors, and reducers
6. Navigation parameters and routes
7. API endpoints, headers, and query parameters
8. Assets, illustrations, and icons
9. Layout styles, flexbox properties, and colors
10. Localization keys and formatting
11. Existing iOS implementation and integration points

Never implement a screen from a partial file snippet without reading the surrounding context.

---

# 3. Architecture & Dependency Flow

Dependencies strictly flow downward (**Downward Dependency Direction**). Navigation is treated as presentation/flow infrastructure, **never as a domain/business dependency**:

```text
         UI / Views (Declarative SwiftUI)
                       │
                       ▼
         Presentation (ViewModels & Navigation Modifiers)
                       │
                       ▼
         Domain (Entities, Use Cases, Scoped Feature Routes)
                       │
                       ▼
         Data (Repositories, Services, Endpoints)
                       │
                       ▼
         Infrastructure (APIClient, EncryptedStorage)
```

### Responsibility-Based Feature Structure

Group code by **architectural responsibility** rather than class-type dumping grounds (`View/`, `ViewModel/`, `Model/`, `Service/`):

```text
Modules/<Feature>/
├── Domain/                         # Business rules, contracts, and scoped routes
│   ├── <Feature>Route.swift        # Scoped Hashable navigation enum
│   └── <Feature>Model.swift        # Pure domain entities & value objects
│
├── Data/                           # Data retrieval, persistence, and DTOs
│   ├── <Feature>Repository.swift   # Repository / Service implementation
│   └── <Feature>Endpoint.swift     # Network endpoints & DTO mapping
│
├── Presentation/                   # UI & presentation state
│   ├── <Feature>View.swift         # Screen SwiftUI view
│   ├── <Feature>ViewModel.swift    # @Observable presentation logic
│   └── <Feature>Navigation.swift   # .featureNavigationDestinations(...) modifier
│
└── <Feature>RootView.swift         # Feature entry point wrapping NavigationStack
```

Only create subdirectories that the feature actually requires. Do not introduce empty files or layers.

---

# 4. React Native to SwiftUI Architecture Mapping

Map concepts by **responsibility and behavior**, not by syntax:

| React Native Concept | Modern SwiftUI (iOS 17+) Equivalent | Notes |
|---|---|---|
| Screen component | `<Feature>View` / RootView | Screen container with toolbar and layout |
| Dumb component | IDDS Primitive / Subview | Stateless, reusable, tokenized UI |
| Custom hook | Presentation logic in ViewModel | Or reusable Swift utility/service |
| Presenter / Selector | Computed properties in `@Observable` ViewModel | Observation tracks access automatically |
| Redux slice / Store | Feature ViewModel / `AppContainer` state | Scoped state, not a giant global dictionary |
| Context Provider | `@Environment` / Dependency Injection | Composition root injects dependencies |
| API client / Axios | `APIClient` + `Endpoint` protocol | Async/await, Codable, typed error handling |
| Service / API helper | Protocol-backed Service/Repository in `Data/` | Injected via `AppContainer`, no singletons |
| React Navigation Stack | `NavigationStack(path:)` + typed route enum | State-driven navigation |
| Route params (`route.params`) | Associated values on `FeatureRoute` enum | e.g. `.detail(id: String)` |
| `StyleSheet.create` | IDDS design tokens (`IddsColor`, `IddsSpacing`, etc.) | Never use magic numbers |
| Modal (`<Modal>`) | `.sheet(isPresented:)` / `.sheet(item:)` | SwiftUI-native presentation |
| Full-screen Modal | `.fullScreenCover(item:)` | Full-screen overlays |
| `useEffect(..., [])` (Mount) | `.task { await viewModel.load() }` | Automatically cancelled on view disappear |
| `useEffect(..., [id])` | `.task(id: id) { await viewModel.load(id: id) }` | Re-triggers when `id` changes |
| `useMemo(..., [deps])` | Computed property on `@Observable` ViewModel | Recalculated efficiently on access |
| `useCallback` | Standard Swift method | Not needed in SwiftUI |
| `FlatList` | `ScrollView` + `LazyVStack` (or `List`) | Check scroll and divider behavior |
| `ScrollView` | `ScrollView` | Respect safe areas and keyboard offsets |
| ActivityIndicator | `IddsSpinner()` | IDDS component |
| Tabler icon | Mapped SF Symbol / IDDS Icon / Bundled SVG | Audit exact icon provenance |

---

# 5. Navigation Architecture

Navigation is **state-driven** and strictly separates app-level orchestration from feature-level navigation.

```text
                       App
                        │
                ┌───────▼────────┐
                │  AppContainer  │
                │ Composition    │
                │ Root / DI      │
                └───────┬────────┘
                        │
                ┌───────▼────────┐
                │ AppCoordinator │
                │ App-level Flow │
                └───────┬────────┘
                        │
      ┌─────────────────┼─────────────────┐
      ▼                 ▼                 ▼
   HomeTab         LinimasaTab        ProfileTab
      │                 │                 │
      ▼                 ▼                 ▼
NavigationStack   NavigationStack   NavigationStack
      │                 │                 │
      ▼                 ▼                 ▼
  HomeRoute        LinimasaRoute     ProfileRoute
      │                 │                 │
      ▼                 ▼                 ▼
.homeNavigationDestinations(...)   (SwiftUI-native view modifier)
      │
      ▼
   View
      │
      ▼
  ViewModel (@Observable)
```

### App-Level Navigation (`AppCoordinator` / `AppRouter`)
Owns cross-cutting, high-level concerns only:
* `AppFlow`: `.splash`, `.unauthenticated`, `.authenticated`
* `AppTab`: Selected main tab index
* `SheetRoute`: Global modals, auth sheets, system dialogs
* Deep link reception and routing to features

### Feature-Level Navigation (`FeatureRoute`)
Each feature defines its own scoped route enum. **Never create a monolithic "God enum"** combining all screens across the application.

```swift
// Domain/ProfileRoute.swift
enum ProfileRoute: Hashable {
    case personalData
    case securitySettings
    case detail(id: String)
}
```

### SwiftUI-Native Destination Modifiers
Instead of standalone resolver classes or imperative push methods, encapsulate route destinations in a feature-scoped View extension:

```swift
// Presentation/ProfileNavigation.swift
extension View {
    func profileNavigationDestinations(router: ProfileRouter) -> some View {
        navigationDestination(for: ProfileRoute.self) { route in
            switch route {
            case .personalData:
                PersonalDataView(router: router)
            case .securitySettings:
                SecuritySettingsView(router: router)
            case .detail(let id):
                ProfileDetailView(id: id, router: router)
            }
        }
    }
}
```

```swift
// ProfileRootView.swift
struct ProfileRootView: View {
    @State private var router = ProfileRouter()

    var body: some View {
        NavigationStack(path: $router.path) {
            ProfileView(router: router)
                .profileNavigationDestinations(router: router)
        }
    }
}
```

### Pragmatic Router Rule
> **Don't abstract navigation until navigation actually becomes complex.**

* **Simple features:** If a feature is self-contained with 1-2 drill-down screens, use `@State private var path: [ProfileRoute] = []` directly in the root view.
* **Dedicated Router:** Introduce an `@Observable final class ProfileRouter` when the feature requires deep link routing, programmatic jumps, coordination from ViewModels, or complex nested flows.

### Deep Linking Pipeline
Deep links follow a deterministic 4-stage pipeline:

```text
URL (Universal Link / smartasn://)
                 │
                 ▼
          DeepLinkParser
                 │
                 ▼
        DeepLinkRoute (enum)
                 │
                 ▼
          AppCoordinator
                 │
                 ▼
     FeatureRouter.path = [...]
```

Never parse URL strings directly inside SwiftUI Views or ad-hoc in `AppDelegate`.

---

# 6. State Management with Swift Observation (iOS 17+)

All new ViewModels and observable state classes must use the Swift Observation framework (`@Observable`).

### Standard ViewModel Pattern

```swift
import SwiftUI

@Observable
@MainActor
final class ProfileViewModel {
    // Observable properties (no @Published required)
    var profile: Profile?
    var isLoading = false
    var isSaving = false
    var error: Error?

    private let service: ProfileServiceProtocol

    init(service: ProfileServiceProtocol) {
        self.service = service
    }

    func loadProfile() async {
        isLoading = true
        error = nil
        do {
            profile = try await service.fetchProfile()
        } catch {
            self.error = error
        }
        isLoading = false
    }
}
```

### View Consumption

In iOS 17+, views own ViewModels using `@State`, **not** `@StateObject`:

```swift
struct ProfileView: View {
    @State private var viewModel: ProfileViewModel

    init(service: ProfileServiceProtocol = AppContainer.shared.profileService) {
        _viewModel = State(initialValue: ProfileViewModel(service: service))
    }

    var body: some View {
        Group {
            if viewModel.isLoading {
                IddsSpinner()
            } else if let profile = viewModel.profile {
                ProfileContent(profile: profile)
            } else if let error = viewModel.error {
                Text(error.localizedDescription)
            }
        }
        .task {
            await viewModel.loadProfile()
        }
    }
}
```

### Two-Way Bindings with `@Bindable`

When passing bindings to controls (e.g. text fields, toggles), use `@Bindable` inside the view:

```swift
struct ProfileEditView: View {
    @Bindable var viewModel: ProfileViewModel

    var body: some View {
        IddsTextField(text: $viewModel.displayName, label: "Nama Lengkap")
    }
}
```

### Multi-Operation State Modeling
Avoid forcing complex screens into a single rigid `LoadState<T>` enum if the screen supports concurrent operations. Explicit boolean flags or scoped states prevent UI flicker and allow:
* Stale data display while refreshing in background
* Independent inline saving/uploading indicators
* Pagination without resetting the main list

---

# 7. React Hook Translation Guide

Determine the **semantic intent** of each React hook rather than converting it mechanically:

### `useEffect`
* **On Mount:** Map to `.task { await viewModel.load() }`.
* **On Dependency Change:** Map to `.task(id: dependency) { await viewModel.load(dependency) }`.
* **On Unmount / Cleanup:** Structured concurrency automatically cancels tasks when the View disappears. Use `defer` or explicit task cancellation if manual cleanup is needed.
* **Avoid:** Do not blindly convert `useEffect` to `.onAppear`. `.onAppear` is synchronous and can fire multiple times during navigation transitions.

### `useState`
* **Local UI state (accordion open, tab index):** `@State private var isExpanded = false`.
* **Business / Server data:** Move to `@Observable` ViewModel property.

### `useMemo`
* Convert to a computed property on the `@Observable` ViewModel:
  ```swift
  var filteredItems: [Item] {
      items.filter { $0.matches(query) }
  }
  ```

### `useCallback`
* Standard Swift method on the ViewModel or View.

---

# 8. Swift Concurrency Standards

* Always run ViewModels and navigation routers on `@MainActor`.
* Use `.task` and `.task(id:)` for async view lifecycles.
* Respect cooperative task cancellation:
  ```swift
  func search(query: String) async {
      searchTask?.cancel()
      searchTask = Task {
          try await Task.sleep(for: .milliseconds(300)) // Debounce
          guard !Task.isCancelled else { return }
          self.results = try await service.search(query: query)
      }
  }
  ```
* Avoid `Task.detached`, `DispatchQueue.global()`, and `DispatchQueue.main.async` unless explicitly interfacing with a non-Sendable legacy API.

---

# 9. Dependency Injection via Composition Root

To ensure testability and prevent hidden global state:
1. **Never add `static let shared` to new services, repositories, or ViewModels.**
2. `AppContainer` owns the lifecycles and instantiates dependencies.
3. Services accept their network clients via constructor injection.
4. ViewModels accept their service protocols via constructor injection.

```swift
// Core/Utils/AppContainer.swift
@MainActor
final class AppContainer: ObservableObject {
    static let shared = AppContainer()

    let apiClient: APIClient

    // Services owned by container
    lazy var profileService: ProfileServiceProtocol = ProfileService(apiClient: apiClient)
    lazy var lowonganService: LowonganServiceProtocol = LowonganService(apiClient: apiClient)

    init(apiClient: APIClient = .shared) {
        self.apiClient = apiClient
    }
}
```

```swift
// Data/ProfileService.swift
protocol ProfileServiceProtocol: Sendable {
    func fetchProfile() async throws -> Profile
}

final class ProfileService: ProfileServiceProtocol {
    private let apiClient: APIClient

    init(apiClient: APIClient) {
        self.apiClient = apiClient
    }

    func fetchProfile() async throws -> Profile {
        try await apiClient.request(ProfileEndpoint.getProfile)
    }
}
```

---

# 10. API and Business Logic Parity

The React Native implementation is the behavioral authority. Audit and preserve:
* HTTP methods, exact endpoint paths, headers, and query parameters
* Request body structure and encoding
* Authentication token injection and refresh handling
* Pagination mechanisms (offset-based vs cursor-based vs page-based)
* Debounce and throttle intervals
* Client-side validation rules and error mappings
* Cache invalidation triggers and pull-to-refresh behavior
* Session expiration and logout side effects

Do not simplify or omit business logic merely because the SwiftUI code would be shorter.

---

# 11. Visual Parity & IDDS Design System

Preserve the visual hierarchy and layout fidelity of the RN implementation:
* **Tokens First:** Always use IDDS design tokens (`IddsColor`, `IddsSpacing`, `IddsRadius`, `IddsShadow`, `IddsTypography`).
* **No Magic Numbers:** Avoid arbitrary padding (e.g. `.padding(13)`). Find the corresponding IDDS token (`IddsSpacing.md.pt`).
* **Primitives:** Prefer IDDS primitives (`IddsButton`, `IddsTextField`, `IddsBadge`, `IddsAvatar`, `IddsSurface`) over raw SwiftUI controls.
* **Safe Areas & Keyboard:** Verify keyboard avoidance, bottom sheet presentation, and notch/home indicator insets.

---

# 12. SwiftUI Visual Pitfalls

Explicitly check during visual parity review:
* **List vs ScrollView:** RN `FlatList` with custom card layouts usually maps better to `ScrollView { LazyVStack(spacing:) { ... } }` rather than SwiftUI `List` (which introduces system styling and separators).
* **Hit Targets:** Ensure custom buttons have adequate tappable area (`.contentShape(Rectangle())` and minimum 44pt).
* **Line Heights & Text Truncation:** Check line limits and multiline text alignments against RN styles.
* **Aspect Ratios:** Verify remote image resizing, aspect ratios, and placeholders.
* **Sheet Detents:** Use `.presentationDetents([.medium, .large])` and `.presentationDragIndicator(.visible)` for bottom sheets.

---

# 13. Assets and Icon Provenance

Every icon and image must have traceable provenance:
1. Search the iOS asset catalog (`Assets.xcassets`) first.
2. Check existing `AppIcon` / Tabler icon mappings.
3. For Tabler icons, map to the existing SVG/SF Symbol mapping.
4. **Never replace missing icons with emoji, unicode symbols, or guessed SF Symbols.**
5. If an icon is missing, add the original SVG asset to the asset catalog or document the deviation.

---

# 14. Accessibility

Accessibility parity is required:
* Configure `accessibilityLabel`, `accessibilityHint`, and `accessibilityTraits` matching RN accessibility props.
* Support **Dynamic Type** using scalable IDDS typography tokens.
* Verify **Dark Mode** contrast across all custom components.
* Respect **Reduce Motion** settings for animations and transitions.

---

# 15. Loading, Error, and Empty States

Map every state that exists in the RN screen:
* **Initial Loading:** Skeleton views (`SkeletonViews.swift`) or `IddsSpinner`.
* **Loaded:** Main content layout.
* **Empty State:** `EmptyStateView` or iOS 17 `ContentUnavailableView`.
* **Error State:** `AppErrorMessage` with retry action.
* **Pull-to-Refresh:** Native `.refreshable { await viewModel.refresh() }`.
* **Inline Saving / Submitting:** Button loading state without tearing down the form.

---

# 16. Porting Workflow (Slice-by-Slice)

Port features vertically in small, verified slices:

```text
1. Select vertical slice (e.g., Domain Model + Service + Screen Read-Only)
2. Audit RN screen, styles, hooks, and API calls
3. Define Scoped Routes in Domain/
4. Implement Repository / Service in Data/ (injected APIClient)
5. Register Service in AppContainer (Composition Root)
6. Implement @Observable ViewModel in Presentation/
7. Build UI with IDDS tokens & primitives in Presentation/
8. Wire navigation via .featureNavigationDestinations(...)
9. Build and eliminate compiler warnings
10. Verify behavioral and visual parity against RN
11. Verify accessibility & Dark Mode
12. Update migration tracker
```

Never port an entire multi-screen module at once without verifying the initial slice.

---

# 17. Completion Gate

A module or slice is complete ONLY when:

### Source Audit
- [ ] Complete RN screen and child components audited
- [ ] Dependencies, hooks, and business logic understood
- [ ] API endpoints, query params, and payloads verified

### Architecture & Standards
- [ ] Targets **iOS 17.0+** baseline (no iOS 16 fallback hacks)
- [ ] Uses **Swift Observation** (`@Observable` + `@State` + `@Bindable`)
- [ ] Follows **Domain / Data / Presentation** modular layout
- [ ] Scoped `FeatureRoute` enum (no monolithic God router)
- [ ] Navigation destinations encapsulated via SwiftUI-native View modifier
- [ ] No `static let shared` in new services; registered in `AppContainer`
- [ ] Business logic isolated in ViewModel/Service, not in Views

### Parity & Polish
- [ ] All visual states mapped (Loading, Loaded, Empty, Error, Refreshing)
- [ ] IDDS tokens used for all colors, typography, spacing, and radii
- [ ] Icon provenance verified; no emoji/glyph placeholders
- [ ] Dynamic Type and VoiceOver verified
- [ ] Light Mode and Dark Mode verified
- [ ] Project builds cleanly with zero new warnings

---

# 18. References

- For plan structure, read [references/example-port-plan.md](references/example-port-plan.md).
- For status conventions and progress reporting, read [references/example-tracker-guide.md](references/example-tracker-guide.md).

---

# 19. Anti-Patterns Summary

```text
❌ Mechanical line-by-line translation of React code
❌ Recreating Redux, Context, or hook architectures in SwiftUI
❌ Using ObservableObject, @Published, or @StateObject for new iOS 17 code
❌ Monolithic "God enum" routers spanning the entire app
❌ Creating service singletons (static let shared) instead of container DI
❌ Grouping by class type (Views/, ViewModels/) instead of Domain/Data/Presentation
❌ Over-abstracting simple navigation when a local @State path suffices
❌ Imperative UIKit navigation controllers or coordinator push logic
❌ Direct API calls or URLSession inside SwiftUI Views
❌ .onAppear used as a default replacement for useEffect
❌ Arbitrary layout numbers (magic numbers) when IDDS tokens exist
❌ Replacing missing icons with emoji or random SF Symbols
❌ Declaring victory just because the project compiles
```

```text
✅ Native iOS 17+ SwiftUI
✅ Swift Observation (@Observable + @State + @Bindable)
✅ State-driven NavigationStack with scoped FeatureRoute enums
✅ SwiftUI-native destination modifiers (.featureNavigationDestinations)
✅ Responsibility-grouped modules (Domain / Data / Presentation)
✅ Composition Root DI via AppContainer
✅ Protocol-backed services with constructor injection
✅ IDDS design tokens and primitives
✅ Structured concurrency (.task, .task(id:), async/await)
✅ Rigorous visual, behavioral, and accessibility parity
```
