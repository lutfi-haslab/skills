---
name: cn-harness
description: "General version-agnostic execution harness and anti-overthinking playbook for Chinese LLM families (Qwen, Kimi/Moonshot, MiniMax, Doubao/Seed, DeepSeek, GLM): capability-based routing, hard stop on verified tools, deterministic script offload, and 2-retry cap."
---

# General Chinese Model Harness (`cn-harness`)

Version-agnostic behavioral guardrails and capability-based routing for Chinese reasoning and non-reasoning models (Qwen, Kimi/Moonshot, MiniMax, Doubao/Seed, DeepSeek, GLM).

## 1. Execution SOP
1. **Route by capability profile, not model name/version:**
   - `fast` (`non_thinking` or `low` effort): extraction, formatting, routing, JSON repair, simple edits.
   - `reasoning` (`thinking_dedicated`, `toggleable` on, or `high` effort): architecture, multi-file debugging, security/logic review.
2. **Offload deterministic work:** Run scripts/CLI (`python3`, `jq`, `rg`, test runner, linter) for math, sorting, filtering, or validation. Never compute these inside `<think>`.
3. **Verify once on the exact target:** Run the concrete test/build/lint check for the changed behavior.
4. **Emit and stop:** Once verified, output the final answer, diff, or JSON immediately.

## 2. Behavioral Guardrails (Anti-Overthinking & Anti-Spin)
- **Hard Stop on Verified Output:** When a command, test, or validator returns success (`exit 0`, `ok: true`, `valid: true`), accept it as ground truth. Never loop *"Wait, let me double check..."*.
- **Strict Scope Boundary:** Solve only the explicit task. Do not invent hypothetical edge cases or unrequested refactors.
- **Retry Cap:** Never repeat the exact same failing command or hypothesis more than `2` times. Switch strategy once; if still blocked, escalate in `3` lines max (what failed, what was tried, 1 question to unblock).
- **Output Discipline:** Keep explanations under 5 lines unless a deep dive is requested.

## 3. Provider-Specific Notes
- For **DeepSeek** (`reasoning_content` tool-loop contract), defer to `deepseek-harness`.
- For **Zhipu GLM** (`toggleable` vs `effort_only` & compaction), defer to `glm-harness`.
- For **Qwen / Kimi / MiniMax / Doubao**: strip unsupported sampling params on dedicated thinking endpoints, enforce `>= Q4` quantization if self-hosted, and cap `max_steps` (`4–5`) + `max_tool_calls` (`6–8`) in orchestrator code.
