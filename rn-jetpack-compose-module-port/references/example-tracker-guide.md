# Example tracker guide

Create one tracker beside the active port plan. Use paths relative to `hasdev/works` for plans, source files, outputs, and evidence.

## Status vocabulary

| Status | Meaning |
| --- | --- |
| PENDING | Not started. |
| IN PROGRESS | Actively being implemented or verified. |
| BLOCKED | Cannot continue; name the missing decision, source, access, or dependency. |
| READY FOR REVIEW | Implementation is complete and evidence is available, awaiting review. |
| VERIFIED | Build, focused checks, and parity verification passed. |
| APPROVED DEVIATION | Deliberate, documented difference accepted by the project owner. |

## Minimal tracker template

```markdown
# Profile Compose port tracker

Plan: ../obsidian-docs/target-android-project/Profil_plan.md
RN source: master/src/modules/Profile
Android destination: target-android-project/app/src/main/java/id/app/project/modules/profile

| Item | Status | Changed files | Evidence | Next action / blocker |
| --- | --- | --- | --- | --- |
| P01 | PENDING | — | — | Audit RN model and API contract. |
```

## Update discipline

Update a row at the end of each verified slice. Name changed files, test/build result, devices and states checked, and material visual or behavioral comparisons. A blocker must name the unresolved input and next responsible action. Keep approved deviations in both the plan and tracker.
