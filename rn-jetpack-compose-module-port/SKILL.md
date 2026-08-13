---
name: rn-jetpack-compose-module-port
description: Port React Native modules into the project Android Jetpack Compose architecture while preserving user-visible behavior, navigation, accessibility, state handling, and visual hierarchy. Use when implementing, planning, or auditing an RN-to-Compose migration in the project Android project.
---

# React Native → project Jetpack Compose module port

Treat the React Native implementation as the behavioral reference and project Android as the architectural reference. Port small, verified slices; preserve intent and user-visible behavior without copying framework-specific structure mechanically.

## Profile source map

For the supplied Profile audit, use these paths relative to the `hasdev/works` directory:

```text
RN:       master/src/modules/Profile
Assets:   master/src/assets
Icons:    master/node_modules/@tabler/icons/icons
Android:  target-android-project
Target:   target-android-project/app/src/main/java/id/app/project/modules/profile
Core:     target-android-project/app/src/main/java/id/app/project/core
UI:       target-android-project/app/src/main/java/id/app/project/ui
Plan:     ../obsidian-docs/target-android-project/Profil_plan.md
```

For another module, retain this layout and replace only the module-specific paths. Record project-relative paths in its plan and tracker.

## project Android architecture

```text
target-android-project/
└── app/
    └── src/main/java/id/app/project/
        ├── MainActivity
        │   └── projectTheme
        │       └── AppNavGraph
        │           ├── app-level NavHost: splash, auth, main, presence, utilities
        │           └── global AppSnackbarHost
        ├── modules/
        │   ├── main/
        │   │   └── MainLayout
        │   │       ├── Scaffold + bottom navigation
        │   │       └── authenticated feature NavHost
        │   └── <feature>/
        │       ├── ui/              composables and screens
        │       ├── ui/components/   feature-local composables
        │       ├── viewmodel/       StateFlow and viewModelScope work
        │       ├── navigation/      typed routes and NavGraphBuilder graph
        │       └── data/
        │           ├── api/         Retrofit-style API declarations
        │           ├── model/       request, response, and UI data types
        │           └── repository/  API/session/query access
        ├── core/
        │   ├── navigation/          app routes and root graph helpers
        │   ├── network/             ApiClient and interceptors
        │   ├── query/               QueryClient, QueryKeys, and query state
        │   ├── session/             SessionManager
        │   └── snackbar/            global snackbar state
        └── ui/
            ├── theme/               iDDS tokens and projectTheme
            └── components/          shared Compose primitives
```

project Android is a Compose-first single-app module. `MainActivity` enables edge-to-edge rendering, applies `projectTheme`, and renders `AppNavGraph`. `AppNavGraph` owns the app-level navigation and installs the global snackbar host.

`MainLayout` owns the authenticated app shell: `Scaffold`, bottom navigation, and the main `NavHost`. Each feature contributes a typed Navigation Compose graph through a `NavGraphBuilder` extension, with typed route objects/data classes and lambdas for navigation. Register feature destinations in the owning graph; keep app-flow transitions in `AppNavGraph` and authenticated feature navigation in `MainLayout`.

Feature code lives in `app/src/main/java/id/app/project/modules/<feature>/` and generally uses `ui`, `ui/components`, `ui/screens`, `viewmodel`, `navigation`, and `data/{api,model,repository}`. Compose screens obtain the feature `AndroidViewModel`/`ViewModel` through `viewModel()`. View models expose `StateFlow` or `MutableStateFlow`, execute work in `viewModelScope`, and call repositories. Repositories wrap Retrofit-style APIs created with `ApiClient` and `SessionManager`; use `QueryClient` and `QueryKeys` for established cached/refetchable data flows.

Use iDDS and shared UI before creating a new primitive: `ui/theme` provides `IddsColor`, `IddsSpacing`, `IddsTypography`, `IddsRadius`, and the app theme; `ui/components` provides `AppScaffold`, `AppIcon`, `AppImage`, `AppButton`, `AppSearch`, `AppBottomSheet`, loading/empty/error states, headers, snackbars, and other shared controls. Use `core/AppAssets` and established resource naming for assets.

## Read before editing

Identify the relevant RN module, direct dependencies, navigation definitions, assets, tests, Android equivalents, and plan row. Read the complete RN screen/component, direct imports, styles, hooks/presenters, store selectors, route definitions, tests, and callers before implementing its Compose slice.

## Architecture mapping

| React Native concern | project Compose equivalent |
| --- | --- |
| Screen/component tree | Feature composables in `ui` and `ui/screens` |
| Hook, presenter, selector | View model state exposed as `StateFlow` |
| API client/service | `data/api` plus repository |
| React Navigation route | Typed Navigation Compose route and graph extension |
| Context/store | View model state, `CompositionLocal`, or established manager |
| StyleSheet/design token | iDDS token, `MaterialTheme`, or shared modifier/component |
| Modal/bottom sheet | Existing `AppBottomSheet` or shared modal component |
| Asset/icon import | `res`/`AppAssets` and established `AppIcon` mapping |

Keep composables focused on rendering and event forwarding. Place asynchronous work, derived state, validation, mapping, caching, and session effects in the established view-model/repository layers.

## Port one verified slice at a time

1. Choose the next unblocked plan item, respecting dependencies: models/contracts, API/repository, view-model state, reusable UI, screen composition, navigation, then polish.
2. Audit the RN slice. Capture visible elements, exact text, conditionals, list keys, callbacks, gestures, routes, sheets/dialogs, validation, accessibility, assets/icons, styles, loading/empty/error states, and business rules.
3. Map each audited item to an existing Android architecture element or document the smallest needed addition.
4. Implement only that slice. Preserve hierarchy, ordering, copy, state transitions, interaction semantics, and route ownership.
5. Run focused unit/instrumentation tests and the normal Gradle build. Exercise relevant states and interactions.
6. Compare with RN at equivalent state, content, screen size, font scale, and system appearance. Correct material differences.
7. Update the plan and tracker with evidence only after verification.

When source, design guidance, backend behavior, or test access is unavailable, record a specific blocker with its project-relative path or source location. Leave the item blocked; do not invent behavior.

## Asset and icon audit

For every image or icon referenced by RN:

1. Extract the exact import/name, variant, tint, size, crop/content scale, rendering mode, and state-specific use.
2. Search Android resources, `AppAssets`, `AppIcon`, and existing shared image helpers by exact and normalized names.
3. If absent, locate the original in the RN asset or Tabler icon directory. Preserve its vector/raster source, dimensions, transparency, and visual weight. Add it to the appropriate Android resource group and mapping using existing conventions.
4. Verify light/dark appearance, tint/original rendering, baseline, padding, density, scale, content description, and accessibility. Record source and destination in the plan.

Never use a Unicode glyph, emoji, arbitrary placeholder, or “similar” Tabler icon for convenience. Never silently rename an asset. If the source asset cannot be found, report it and use the least-risk existing shared fallback only with an explicit note.

## Token and parity rules

- Translate RN `StyleSheet` values to existing `IddsSpacing`, `IddsColor`, `IddsTypography`, `IddsRadius`, theme values, and shared Compose components/modifiers.
- Reuse `AppScaffold`, `AppIcon`, `AppImage`, `AppButton`, `AppSearch`, `AppBottomSheet`, shared headers, skeletons, empty/error states, snackbar, and keyboard utilities where applicable.
- Do not hardcode colors, spacing, font sizes, corner radii, elevations, row heights, or magic offsets when a token/component exists. Add a token only when iDDS lacks the value and project convention supports it.
- Preserve exact text, capitalization, localization, font weight, line height, alignment, truncation, divider thickness, borders, z-order, edge-to-edge/window-inset behavior, and touch targets.
- Preserve loading, skeleton, empty, error, retry, refetching, submitting, disabled, image-loading, permission-denied, and offline states.
- Preserve debounce/throttle timing, validation, pagination, refresh, upload encoding, API error mapping, `QueryClient` invalidation, logout/session reset, and all business rules.

## Completion gate

Mark a plan item verified only when all applicable checks are true:

- RN source and direct dependencies were audited.
- Every rendered element, state, interaction, route, and business rule has an Android counterpart.
- Existing Android architecture and iDDS/shared components were reused where appropriate.
- Asset/icon provenance and rendering were checked.
- Focused tests and the normal Gradle build passed, or the exception is recorded.
- Relevant device, font-scale/accessibility, and appearance checks were completed.
- The plan and tracker name changed files, evidence, deviations, and remaining risks.

## References

- For a plan structure, read [references/example-port-plan.md](references/example-port-plan.md).
- For status conventions and progress reporting, read [references/example-tracker-guide.md](references/example-tracker-guide.md).
