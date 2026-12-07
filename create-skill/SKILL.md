---
name: create-skill
description: "Author or refactor a first-party skill for lutfi-haslab/skills using Poteto's anti-bloat rules and Matt Pocock's user-vs-model invocation split, with validated YAML frontmatter and Codex metadata."
disable-model-invocation: true
---

# Create Skill

Create lean, composable first-party skills that stay fast to load and easy to maintain across Codex, Claude Code, OpenCode, and Agents.

## 1. Structural Check First (Anti-Bloat Gate)
Before creating a skill, ask: **can this be enforced stronger than Markdown?**
1. Mechanical rule (formatting, forbidden imports, static checks) -> put it in a **linter, type system, or CI check** (`golangci-lint`, `eslint`, `swiftlint`, `slither`).
2. Repeatable check -> put it in a **test or script**.
3. Judgment-heavy workflow or domain reference -> build a **skill**.

## 2. Pick the Invocation Axis
- **User-invoked orchestrator** (e.g., `/lutfi-mode`, `/review`, `/change-request`):
  - Set `disable-model-invocation: true` in `SKILL.md`.
  - Set `allow_implicit_invocation: false` in `agents/openai.yaml`.
  - May invoke model-invoked skills, never silently chain unrelated user-invoked skills.
- **Model-invoked discipline / domain reference** (e.g., `idds`, `react-native`, `go-wails`):
  - Omit `disable-model-invocation` (or set `false`).
  - Write a trigger-specific `description` naming exact frameworks, file patterns, or tasks.

## 3. Scaffold Using Repo Conventions
```text
<skill-name>/
├── SKILL.md                  # Core workflow/rules (target <= 150 lines)
├── agents/
│   └── openai.yaml           # Codex UI metadata & invocation policy
├── references/               # Optional: deep checklists, token tables, specs
└── templates/                # Optional: copyable output scaffolds
```
Start from `templates/SKILL.template.md`. Always double-quote `description` in YAML frontmatter when it contains colons (`:`).

## 4. Authoring Standards
- **Imperative, not conversational**: State exact steps, inputs, and verification commands.
- **Progressive disclosure**: Keep `SKILL.md` short; offload domain checklists and examples into `references/`.
- **Zero dangling references**: Only reference skills and files that actually exist in `lutfi-haslab/skills`.
- **Verification gate**: Every workflow skill must declare how the agent proves completion.

## 5. Integrate & Validate
1. Validate YAML frontmatter (`SKILL.md`) and `agents/openai.yaml`.
2. Add the skill to root `README.md` (and `lutfi-mode` / `find-skill` routing if applicable).
3. Test installation with `./install.sh --skill <skill-name> --dry-run`.
