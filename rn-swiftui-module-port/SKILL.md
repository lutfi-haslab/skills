---
name: rn-swiftui-module-port
description: Port React Native modules into the Project iOS SwiftUI architecture while preserving user-visible behavior, navigation, accessibility, state handling, and visual hierarchy. Use when implementing, planning, or auditing an RN-to-SwiftUI migration in the Project iOS project.
---

# React Native → Project SwiftUI module port

Treat the React Native implementation as the behavioral reference and Project iOS as the architectural reference. Port in small, verified slices; preserve intent and user-visible behavior without copying framework-specific structure mechanically.

## Profile source map

For the supplied Profile audit, use these paths relative to the `hasdev/works` directory:

```text
RN:       master/src/modules/Profile
Assets:   master/src/assets
Icons:    master/node_modules/@tabler/icons/icons
iOS:      target-ios-project
Target:   target-ios-project/target-ios-project/Modules/Profile
Core:     target-ios-project/target-ios-project/Core/Theme/Idds + target-ios-project/target-ios-project/Core/Utils
Plan:     ../obsidian-docs/target-ios-project/Profil_plan.md
```

For another module, retain this layout and replace only the module-specific paths. Record project-relative paths in its plan and tracker.

## Project SwiftUI architecture

```text
target-ios-project/
└── target-ios-project/
    ├── AppDelegate + SceneDelegate
    │   └── AppRouter
    │       └── UIHostingController(RootCoordinatorView)
    │           ├── AppCoordinator
    │           │   ├── app flow: splash / unauthenticated / authenticated
    │           │   ├── selected tab and deep links
    │           │   └── global sheets and full-screen covers
    │           └── feature routers as environment objects
    ├── Modules/
    │   └── <Feature>/
    │       ├── Model/       data types and Codable models
    │       ├── Service/     API access and feature operations
    │       ├── ViewModel/   @MainActor ObservableObject UI state
    │       ├── View/        feature root, screens, and local components
    │       ├── Routes/      typed route definitions
    │       └── Router/      NavigationStack path ownership
    └── Core/
        ├── Theme/Idds/      tokens, styles, and shared components
        └── Utils/           app routing, DI container, helpers, sheets
```

The Project is UIKit-hosted SwiftUI. `AppDelegate` and `SceneDelegate` start the app; `AppRouter` installs `RootCoordinatorView` in a `UIHostingController`. `AppCoordinator` owns app flow, selected tab, deep links, and global presentation.

Each feature lives in `target-ios-project/Modules/<Feature>/` with `Model`, `Service`, `ViewModel`, `View`, `Routes`, and usually `Router` folders. A feature root view owns a `NavigationStack`; its `FeatureRouter` owns the typed route path. `RootCoordinatorView` creates feature routers as `@StateObject` values and supplies them through the environment. Keep navigation in the appropriate feature router; reserve `AppCoordinator` for cross-feature flow and global presentation.

Feature view models are `@MainActor` `ObservableObject`s with `@Published` UI state. They receive services by initializer when practical; their default initializer resolves established services through `AppContainer.shared`. Services typically wrap `APIClient.shared` and use `async/await`. Keep networking, data mapping, validation, cache/session effects, and asynchronous state transitions outside views.

Use iDDS from `Core/Theme/Idds` for tokens (`IddsColor`, `IddsSpacing`, `IddsTypography`, `IddsRadius`, `IddsShadow`) and components. Reuse shared presentation from `Modules/Common/View` and Core utilities, including `ScaffoldView`, `AppIcon`, `AppImage`, `PrimaryButtonView`, `SearchFieldView`, `AppBottomSheet`/`AppBottomSheetOverlay`, skeletons, snackbar, error states, and keyboard helpers when applicable.

## Read before editing

Identify the relevant RN module, direct dependencies, navigation definitions, assets, tests, existing iOS equivalents, and plan row. Read the complete relevant RN screen/component, direct imports, styles, hooks/presenters, state store selectors, route definitions, tests, and callers before implementing its corresponding SwiftUI slice.

## Architecture mapping

| React Native concern | SwiftUI equivalent |
| --- | --- |
| Screen/component tree | Feature views and local presentation components |
| Hook, presenter, selector | View model or observable feature state |
| API client/service | Protocol-backed service/repository layer |
| React Navigation route | Typed route, coordinator, or navigation destination |
| Context/store | Injected dependency or environment state |
| StyleSheet/design token | Existing SwiftUI design-system token or modifier |
| Modal/bottom sheet | Root-owned `sheet`, `fullScreenCover`, or existing overlay |
| Asset/icon import | Asset Catalog entry or established icon mapping |

Keep views focused on rendering and user intent. Place asynchronous work, derived state, validation, mapping, caching, and side effects in the established view-model/service layers.

## Port one verified slice at a time

1. Choose the next unblocked plan item, respecting dependencies: models/contracts, services, state, reusable presentation, screen composition, navigation, then polish.
2. Audit the RN slice. Capture visible elements, exact text, conditionals, list identity, gestures, callbacks, navigation, sheets/dialogs, validation, accessibility, assets/icons, styles, loading/empty/error states, and business rules.
3. Map every audit item to an existing SwiftUI architecture element or document the smallest needed addition.
4. Implement only that slice. Preserve hierarchy, ordering, copy, state transitions, interaction semantics, and route ownership.
5. Build and run focused tests. Exercise the relevant states and interactions.
6. Compare the implementation with the RN reference at equivalent state, content, appearance, and device conditions. Correct material differences.
7. Update the plan and tracker with evidence only after the slice is verified.

When required source, design guidance, backend behavior, or test access is unavailable, record a specific blocker with its project-relative path or source location. Leave the item blocked; do not invent behavior.

## Asset and icon audit

For every image or icon referenced by RN:

1. Extract the exact import/name, variant, tint, size, crop/content mode, rendering mode, and state-specific use.
2. Search the iOS project and Asset Catalog by exact and normalized names. Check existing `AppIcon`, `AppTablerIcons`, image helpers, and Core mappings.
3. If absent, locate the original in the RN asset directory or Tabler icon directory. Preserve the original vector/raster, dimensions, transparency, and visual weight. Add it to the correct iOS catalog/group and mapping using the project’s conventions.
4. Verify light/dark appearance, template/original rendering, baseline, padding, scale, and accessibility. Record source and destination in the plan.

Never use a Unicode glyph, SF Symbol, emoji, arbitrary placeholder, or “similar” Tabler icon for convenience. Never silently rename an asset. If the source asset truly cannot be found, report it and use the least-risk existing Core fallback only with an explicit note.

## Token and parity rules

- Translate RN `StyleSheet` values to existing `IddsSpacing`, `IddsColor`, `IddsTypography`, `IddsRadius`, `IddsShadow`, dimensions, and Core modifiers.
- Reuse `Idds*`, `ScaffoldView`, `AppIcon`, `AppImage`, `IddsInfoRow`, `IddsCard`, `PrimaryButtonView`, `SearchFieldView`, `AppSheet`/`AppBottomSheetOverlay`, skeletons, error states, snackbar, and keyboard helpers where applicable.
- Do not hardcode colors, spacing, font sizes, corner radii, shadows, row heights, or magic offsets when a token/component exists. Add a token only when the design system lacks the value and the project owner’s convention supports it.
- Preserve exact text, capitalization, localization keys, font weight, line height, alignment, truncation, divider thickness, borders, z-order, safe-area behavior, and hit targets.
- Preserve loading, skeleton, empty, error, retry, refetching, submitting, disabled, image-loading, permission-denied, and offline states.
- Preserve debounce/throttle timing, validation, pagination, refresh, upload encoding, API error mapping, cache invalidation, logout/session reset, and all business rules.
- Compile success is necessary but not sufficient. Verify state transitions and visual output on the project’s representative device sizes and appearance modes.

## Completion gate

Mark a plan item verified only when all applicable checks are true:

- RN source and direct dependencies were audited.
- Every rendered element, state, interaction, navigation path, and business rule has a target counterpart.
- Existing iOS architecture and design-system primitives were reused where appropriate.
- Asset/icon provenance and rendering were checked.
- Focused tests and the normal build command passed, or the exception is recorded.
- Relevant device, accessibility, and appearance checks were completed.
- The plan and tracker name changed files, evidence, deviations, and remaining risks.

## References

- For a plan structure, read [references/example-port-plan.md](references/example-port-plan.md).
- For status conventions and progress reporting, read [references/example-tracker-guide.md](references/example-tracker-guide.md).
