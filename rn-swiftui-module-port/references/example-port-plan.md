# Example RN → Project SwiftUI port plan

Copy this file into `../obsidian-docs/target-ios-project/` from the `hasdev/works` directory. Keep all paths relative to `hasdev/works`.

## Scope

- Feature: `Profile`
- RN root: `master/src/modules/Profile`
- iOS root: `target-ios-project/target-ios-project/Modules/Profile`
- Plan: `../obsidian-docs/target-ios-project/Profil_plan.md`
- Tracker: `../obsidian-docs/target-ios-project/Profil_tracker.md`
- RN navigation source: `master/src/<navigation source>`
- iOS build command: `<project's normal build command>`
- Verification devices/states: `<devices, appearance, accessibility scale, fixtures>`

## Decisions and assumptions

| Topic | Decision | Evidence/source | Owner | Status |
| --- | --- | --- | --- | --- |
| Architecture | `Domain / Data / Presentation + @Observable ViewModel + AppContainer DI` | `target-ios-project/target-ios-project/Modules/Profile` | `<name>` | CONFIRMED |
| Navigation | `State-driven NavigationStack + ProfileRoute + .profileNavigationDestinations(...)` | `target-ios-project/target-ios-project/Modules/Profile/Presentation/ProfileNavigation.swift` | `<name>` | CONFIRMED |
| Design system | `IDDS tokens and primitives` | `target-ios-project/target-ios-project/Core/Theme/Idds` | `<name>` | CONFIRMED |

## Port items

| ID | Slice | RN evidence | SwiftUI destination | Dependencies | Status | Verification evidence |
| --- | --- | --- | --- | --- | --- | --- |
| P01 | Domain models, API contracts & scoped routes | `master/src/modules/Profile/<source>` | `target-ios-project/target-ios-project/Modules/Profile/Domain/` | — | PENDING | — |
| P02 | Repository / Service & DI registration | `master/src/modules/Profile/<source>` | `target-ios-project/target-ios-project/Modules/Profile/Data/` & `AppContainer` | P01 | PENDING | — |
| P03 | @Observable ViewModel & state handling | `master/src/modules/Profile/<source>` | `target-ios-project/target-ios-project/Modules/Profile/Presentation/ProfileViewModel.swift` | P01, P02 | PENDING | — |
| P04 | Presentation views, IDDS components & navigation | `master/src/modules/Profile/<source>` | `target-ios-project/target-ios-project/Modules/Profile/Presentation/` | P03 | PENDING | — |

## Parity checklist per item

- Visible hierarchy, text, localization, typography, spacing, colors, borders, and images
- Loading, empty, error, retry, disabled, and success states
- Navigation, sheets/dialogs, gestures, keyboard/focus, and safe-area behavior
- Validation, API mapping, caching, pagination/refresh, permissions, and analytics where applicable
- Accessibility labels, traits, order, Dynamic Type, and VoiceOver actions
- Asset/icon source, size, tint, rendering mode, and appearance behavior

## Deviations and blockers

| Item | Type | Description | Evidence | Resolution/next step |
| --- | --- | --- | --- | --- |
| `<ID>` | BLOCKED or APPROVED DEVIATION | `<specific issue>` | `<project-relative path or link>` | `<action and owner>` |
