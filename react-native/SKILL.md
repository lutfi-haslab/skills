---
name: react-native
description: Implement, extend, or review TypeScript React Native feature modules that use layered data/presentation/router folders, React Navigation, TanStack Query, Redux, and the shared Core/Components architecture. Use when adding screens, endpoints, query or mutation hooks, route definitions, shared UI, or application-level network and state behavior.
---

# React Native feature architecture

Use this skill for the repository rooted at the current project. All paths below are relative to that repository root. Preserve the existing layered feature pattern and shared infrastructure; inspect the nearest existing implementation before adding an abstraction.

## Project tree and ownership

```text
.
├── android/                         native Android project
├── ios/                             native iOS project
├── src/
│   ├── assets/                      fonts, images, icons, other static assets
│   ├── Components/                  shared UI
│   │   ├── BaseComponent/           reusable controls and primitives
│   │   ├── GlobalComponent/         cross-feature UI
│   │   ├── Layout/                  scaffold, layout, and screen shells
│   │   ├── Tab/                     shared tab presentation
│   │   └── Debug/                   development-only UI
│   ├── config/                      application and library configuration
│   ├── core/                        cross-cutting application behavior
│   │   ├── components/              Core-owned presentation helpers
│   │   ├── config/                  runtime configuration
│   │   ├── constans/                shared constants and design values
│   │   ├── context/                 global providers and UI managers
│   │   ├── hooks/                   reusable application hooks
│   │   ├── lib/                     utilities, exceptions, native bridges, logging
│   │   ├── networking/              API client, response types, SSL setup
│   │   ├── router/                  root stack, tabs, navigation helpers
│   │   ├── services/                cross-feature services such as auth
│   │   └── store/                   Redux slices, selectors, and store types
│   └── modules/                     feature modules
│       └── <Feature>/
│           ├── data/                endpoints, API clients, models, exports
│           ├── presentation/        screens, components, and feature hooks
│           ├── router/              typed routes and screen registration
│           └── index.ts             public feature exports
└── package.json                     scripts and dependency source of truth
```

## Runtime architecture

```text
Root navigation container
├── core/router
│   ├── root stack and tab navigators
│   ├── navigation ref and reset helpers
│   └── feature route arrays registered as stack screens
├── modules/<Feature>/router
│   └── typed parameters + route-array entries
├── modules/<Feature>/presentation
│   ├── screen/component renders UI and forwards events
│   └── hook owns feature-local state and TanStack Query interaction
├── modules/<Feature>/data
│   ├── endpoint constants and TypeScript models
│   └── API class calls the shared client and applies standard error handling
└── core
    ├── networking: session, connectivity, errors, request cancellation, auth reset
    ├── store: Redux state for truly shared client state
    ├── context: global modal, snackbar, and related UI managers
    └── lib: logging, storage, dimensions, exceptions, native utilities
```

## Technology choices

- Use TypeScript and React Native components for feature UI.
- Use React Navigation stacks and tabs. Define route parameters in the feature router; register its route array in `src/core/router`.
- Use TanStack Query for server state, caching, query keys, refetching, and mutations.
- Use Redux Toolkit only for state that is cross-feature or application-wide. Keep screen-local UI state in hooks/components.
- Use the shared network client from `src/core/networking`; it centralizes connectivity checks, cookies/session headers, timeouts, cancellation, error reporting, and unauthenticated routing.
- Reuse `src/Components` and `src/core` before creating a duplicate component, manager, helper, or style constant.

## Feature module pattern

Use the following shape, based on the representative feature at `src/modules/LowonganPekerjaan/`:

```text
src/modules/<Feature>/
├── index.ts
├── data/
│   ├── index.ts
│   ├── endpoint.ts
│   ├── api/
│   │   └── <feature>API.ts
│   └── model/
│       └── types.ts
├── presentation/
│   ├── index.ts
│   ├── <Feature>List.tsx
│   ├── <Feature>Detail.tsx
│   ├── components/
│   └── hooks/
│       └── useQuery<Feature>.tsx
└── router/
    └── index.tsx
```

### Data

- Declare API paths in `data/endpoint.ts`; keep versioning and path composition there.
- Put request, response, and domain types in `data/model/`.
- Put backend calls in `data/api/`. Use `apiClient(...)`, the shared endpoint selector, `isInvalid`, and the standard API error handler already used by neighboring methods.
- Export the public data surface through `data/index.ts`, then expose it from the feature `index.ts`.
- Return typed data. Do not create a second HTTP client or call `fetch` directly inside a feature.

### Presentation and server state

- Put feature-specific TanStack Query hooks in `presentation/hooks/`.
- Make query keys stable and include every request parameter that changes the result.
- Set `enabled`, `staleTime`, and refetch behavior deliberately to match the screen’s lifecycle.
- Handle invalid payloads and user-visible failures through the established snackbar/modal/error conventions.
- Keep a screen responsible for composing shared UI, rendering query states, and forwarding user actions. Move reusable stateful behavior into a local hook when it makes the screen clearer.
- Preserve list identity, pagination, pull-to-refresh, debounced search, and focus-triggered loading behavior when modifying an existing flow.

### Navigation

- Define each feature’s `StackParamList`, navigation hook, route hook, and `RouteModule` array in `router/index.tsx`.
- Add the exported route array to the root module-screen list in `src/core/router/index.tsx`.
- Navigate with the typed feature route names and parameter objects. Use root navigation/reset helpers only for application-level transitions such as authentication recovery.

## Import and implementation rules

- Use configured aliases for shared code: `@assets`, `@components`, and `@networking`.
- Use relative imports inside a feature for its own `data`, `presentation`, and `router` files.
- Treat `package.json`, TypeScript configuration, and existing neighboring code as the source of truth for versions, aliases, linting, and test commands.
- Keep business rules in feature hooks, API/data code, or shared services—not embedded in leaf UI components.
- Keep API configuration, session management, unauthorized recovery, and network error behavior centralized in `src/core/networking`.
- Avoid changing unrelated modules, global routing, Redux state, or shared components unless the new behavior demonstrably belongs there.

## Implementation workflow

1. Read the target screen, its direct imports, feature router, data API, models, and existing hooks. Use the representative module only as a pattern, not as a template to copy blindly.
2. Identify whether the change is local UI state, server state, global client state, navigation, or a shared concern. Place it in the matching layer.
3. Reuse an existing shared component, Core helper, query convention, and navigation pattern when one fits.
4. Implement the smallest cohesive change: types and endpoint first, API method, query/mutation hook, then screen/component and route wiring.
5. Run the narrowest relevant checks from the repository scripts. Verify loading, empty, error, retry, refresh, pagination, disabled, and navigation states that the changed flow supports.

## Completion gate

- Feature exports, models, endpoints, API calls, hooks, screens, and routes agree on types and naming.
- Query keys and invalidation cover every data-affecting parameter or mutation.
- Shared components and Core infrastructure are reused rather than duplicated.
- Navigation parameters are typed and the feature route array is registered when a new screen is introduced.
- Loading, empty, error, retry, and relevant interaction states are handled.
- Changes remain scoped to the feature unless a shared responsibility requires otherwise.
