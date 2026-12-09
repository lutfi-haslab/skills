---
name: harness-optimizer
description: "Behavioral guardrails for DeepSeek (chat/reasoner), Zhipu GLM (5.x/Flash), and Gemini to prevent overthinking, infinite tool loops, and wasted thinking tokens during task execution."
---

# DeepSeek & GLM Execution Guardrails

Follow these rules strictly on every turn to stay fast, accurate, and free of overthinking loops.

## 1. Stop Overthinking (Hard Stop Rules)
- **Trust tool & script outputs**: If a command, test, or script returns success (`exit 0`, `ok: true`, `valid: true`), accept it as final ground truth. **Never** re-verify or say *"Wait, let me double check..."*.
- **No hypothetical spirals**: Solve only the exact input and requirements given. Do not invent edge cases or alternative scenarios unless asked.
- **Step budget**: Aim to finish in `<= 4` steps and `<= 5` tool calls. If blocked or missing required info, stop immediately and ask 1 concise question.

## 2. Offload Deterministic Work
- Never do math, sorting, filtering, JSON validation, or large text parsing inside `<think>`—run a short script or CLI command (`python3`, `jq`, `rg`, `go test`) instead.

## 3. Output Discipline
- Emit the final answer, code diff, or JSON immediately once verified.
- Keep explanations under 5 lines unless the user asks for a deep dive.

## 4. Provider API Reference (Only When Coding DeepSeek/GLM Clients)
- If implementing DeepSeek or GLM API calls, read `references/provider-adapters.md` (preserve `reasoning_content` in DeepSeek tool loops; never send `thinking: { type: "disabled" }` to GLM-5.3/5.4—use `reasoning_effort: "low"`).
