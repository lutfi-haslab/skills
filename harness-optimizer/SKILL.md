---
name: harness-optimizer
description: "Design and apply thin execution harnesses and anti-overthinking SKILL.md patterns for DeepSeek (chat/reasoner), Zhipu GLM (5.x/Flash), and Gemini: model-tier routing, max_steps/tool-call loop guards, deterministic script offload, and hard stop rules."
disable-model-invocation: true
---

# Harness & Anti-Overthink Optimizer

Prevent reasoning models (DeepSeek R1/Reasoner, GLM-5.x Thinking, Gemini) from overthinking, infinite tool loops, and parameter errors (`HTTP 400`).

## 1. Execution Harness Rules (`CR-HARNESS-001`)
1. **Model-Tier Routing**: Route `60–70%` of routine tasks (extraction, formatting, classification, JSON repair) to `fast` (`deepseek-chat`, `glm-5.3-flash` with `reasoning_effort: "low"`). Reserve `reasoning` (`deepseek-reasoner`, `glm-5.4`) for architecture, complex debugging, and security reviews.
2. **Hard Loop Guards**: Enforce `max_steps` (default `4`) and `max_tool_calls` (default `5`). On limit exceeded, force a best-effort final answer—never loop indefinitely.
3. **Deterministic Offload**: Move math, filtering, validation, and parsing into `scripts/` rather than LLM `<think>` blocks.
4. **Structured Output Gate**: Validate against JSON Schema; allow at most `1x` repair call on tier `fast`.
5. **Provider-Specific Guardrails**: Read `references/provider-adapters.md` before writing DeepSeek or GLM API payloads (`reasoning_content` preservation in DeepSeek tool loops; never send `thinking: { type: "disabled" }` to GLM-5.3/5.4).

## 2. Anti-Overthinking Skill Rules (`CR-SKILLS-001`)
When authoring or refactoring skills for DeepSeek/GLM, use `templates/skill-anti-overthink.template.md`:
- **On-demand loading**: Keep `index.yaml` / `SKILL.md` lean (`< 1,500` tokens).
- **Explicit SOP + Hard Stop Rule**: Trust `ok: true` / `valid: true` from scripts/tools—forbid manual re-verification loops (*"Wait, let me double check..."*).
- **2–3 Few-Shot Examples**: Include concrete `Input -> Output` pairs (normal, missing input, rejected).
