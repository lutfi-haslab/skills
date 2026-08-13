# Example RN → project Compose port plan

Copy this file into `../obsidian-docs/target-android-project/` from the `hasdev/works` directory. Keep all paths relative to `hasdev/works`.

## Scope

- Feature: `Profile`
- RN root: `master/src/modules/Profile`
- Android root: `target-android-project/app/src/main/java/id/app/project/modules/profile`
- Plan: `../obsidian-docs/target-android-project/Profil_plan.md`
- Tracker: `../obsidian-docs/target-android-project/Profil_tracker.md`
- RN navigation source: `master/src/<navigation source>`
- Build command: `target-android-project/gradlew :app:assembleDebug`
- Verification devices/states: `<device sizes, dark mode, font scale, fixtures>`

## Decisions and assumptions

| Topic | Decision | Evidence/source | Owner | Status |
| --- | --- | --- | --- | --- |
| Architecture | `ui + viewmodel + data/api/repository` | `target-android-project/app/src/main/java/id/app/project/modules/profile` | `<name>` | CONFIRMED |
| Navigation | `Typed Navigation Compose routes in profileGraph` | `target-android-project/app/src/main/java/id/app/project/modules/profile/navigation/ProfileNavigation.kt` | `<name>` | CONFIRMED |
| Design system | `iDDS and shared Compose components` | `target-android-project/app/src/main/java/id/app/project/ui` | `<name>` | CONFIRMED |

## Port items

| ID | Slice | RN evidence | Compose destination | Dependencies | Status | Verification evidence |
| --- | --- | --- | --- | --- | --- | --- |
| P01 | Model, API, and repository contract | `master/src/modules/Profile/<source>` | `target-android-project/app/src/main/java/id/app/project/modules/profile/data` | — | PENDING | — |
| P02 | View-model state and cached/refetch behavior | `master/src/modules/Profile/<source>` | `target-android-project/app/src/main/java/id/app/project/modules/profile/viewmodel` | P01 | PENDING | — |
| P03 | Reusable composable | `master/src/modules/Profile/<source>` | `target-android-project/app/src/main/java/id/app/project/modules/profile/ui/components` | P01 | PENDING | — |
| P04 | Screen and typed navigation route | `master/src/modules/Profile/<source>` | `target-android-project/app/src/main/java/id/app/project/modules/profile/{ui,navigation}` | P02, P03 | PENDING | — |

## Deviations and blockers

| Item | Type | Description | Evidence | Resolution/next step |
| --- | --- | --- | --- | --- |
| `<ID>` | BLOCKED or APPROVED DEVIATION | `<specific issue>` | `<project-relative path or link>` | `<action and owner>` |
