# Lutfi Agent Skills (`lutfi-haslab/skills`)

Personal, high-rigor agent skills collection for Full-Stack, Systems, Go (Backend, Wails, Native MyGO), React Native, Swift, Blockchain, and Design.

## Quick Install (`skills.sh`)

Install all skills or pick specific ones using [`skills.sh`](https://www.skills.sh/):

```bash
# Install all skills interactively
npx skills add lutfi-haslab/skills

# Install all skills globally without prompts
npx skills add lutfi-haslab/skills -g -y

# Install specific skills
npx skills add lutfi-haslab/skills --skill lutfi-mode --skill review --skill change-request
```

Or use the local installer:

```bash
./install.sh --list
./install.sh --all
```

## Current Skills

| Skill | Invocation | Purpose |
| --- | --- | --- |
| `lutfi-mode` | User (`/lutfi-mode`) | Default engineering entry point: goal first, data shape, verification gate, zero slop. |
| `architect` | User (`/architect`) | Design data shapes, deep module boundaries, and technical RFCs before coding. |
| `interrogate` | User (`/interrogate`) | Stress-test plans, contracts, and one-way-door risks before writing code. |
| `debug` | User (`/debug`) | Repro-first root-cause debugging and regression testing. |
| `deslop` | User (`/deslop`) | Strip dead code, leftover logs, and redundant comments before review/commit. |
| `change-request` | User (`/change-request`) | End-to-end CR workflow: grill scope delta, blast-radius & door audit, minimal diff, verify. |
| `review` | User (`/review`) | Two-axis code/PR review (Spec & Blast Radius + Engineering/Security) with stack checklists. |
| `handoff` | User (`/handoff`) | Crisp session handoff with verified state, files changed, risks, and next action. |
| `commit` | User (`/commit`) | Clean Conventional Commits without any `Co-authored-by` or AI trailers. |
| `create-skill` | User (`/create-skill`) | Author or refactor lean, composable skills with anti-bloat gates and Codex metadata. |
| `deepseek-harness` | Model / User | Version-agnostic DeepSeek guardrails, `reasoning_content` tool-loop rules, and adapter config. |
| `glm-harness` | Model / User | Version-agnostic Zhipu GLM guardrails, `thinking_control_mode` rules, and compaction. |
| `cn-harness` | Model / User | General anti-overthinking harness for Chinese LLMs (Qwen, Kimi, MiniMax, Doubao, DeepSeek, GLM). |
| `design` | Model / User | Generic design studio: UI, Swiss 16-col Slides, 60fps HTML/GSAP motion, 3D. |
| `idds` | Model | INA Digital Design System (IDDS) tokens, colors, typography, and component rules. |
| `kanban` | Model / User | Manage project Kanban board and task tracker using `.kanban/kanban.md`. |
