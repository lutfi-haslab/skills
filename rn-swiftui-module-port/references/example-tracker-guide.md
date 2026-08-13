# Example tracker guide

Create one tracker beside the active port plan. Use paths relative to `hasdev/works` for plans, source files, outputs, and evidence.

## Status vocabulary

| Status | Meaning |
| --- | --- |
| PENDING | Not started. |
| IN PROGRESS | Actively being implemented or verified. |
| BLOCKED | Cannot continue; include the exact missing decision, source, access, or dependency. |
| READY FOR REVIEW | Implementation is complete and evidence is available, awaiting review. |
| VERIFIED | Build, focused checks, and parity verification passed. |
| APPROVED DEVIATION | Deliberate, documented difference accepted by the project owner. |

## Minimal tracker template

```markdown
# <FeatureName> SwiftUI port tracker

Plan: ../obsidian-docs/target-ios-project/Profil_plan.md
RN source: master/src/modules/Profile
iOS destination: target-ios-project/target-ios-project/Modules/Profile

| Item | Status | Changed files | Evidence | Next action / blocker |
| --- | --- | --- | --- | --- |
| P01 | PENDING | — | — | Audit RN model and API contract. |
```

## Update discipline

Update a row at the end of each verified slice. Name the changed files, build/test command or result, devices and states checked, and any material visual or behavioral comparison. A blocker must name the exact unresolved input and the next responsible action. Keep approved deviations in both the plan and tracker.
