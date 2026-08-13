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
| Architecture | `Feature folders + ObservableObject view model + service` | `target-ios-project/target-ios-project/Modules/Profile` | `<name>` | CONFIRMED |
| Navigation | `ProfileRouter path inside ProfileRootView` | `target-ios-project/target-ios-project/Modules/Profile/Router/ProfileRouter.swift` | `<name>` | CONFIRMED |
| Design system | `iDDS tokens and shared views` | `target-ios-project/target-ios-project/Core/Theme/Idds` | `<name>` | CONFIRMED |

## Port items

| ID | Slice | RN evidence | SwiftUI destination | Dependencies | Status | Verification evidence |
| --- | --- | --- | --- | --- | --- | --- |
| P01 | Model and API contract | `master/src/modules/Profile/<source>` | `target-ios-project/target-ios-project/Modules/Profile/Model` | — | PENDING | — |
| P02 | Feature state and loading/error mapping | `master/src/modules/Profile/<source>` | `target-ios-project/target-ios-project/Modules/Profile/ViewModel` | P01 | PENDING | — |
| P03 | Reusable row/card | `master/src/modules/Profile/<source>` | `target-ios-project/target-ios-project/Modules/Profile/View` | P01 | PENDING | — |
| P04 | Main screen and navigation | `master/src/modules/Profile/<source>` | `target-ios-project/target-ios-project/Modules/Profile/View` | P02, P03 | PENDING | — |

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
