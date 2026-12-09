# DeepSeek Harness Adapter Guide (Version-Agnostic)

Design your adapter around **declared model capabilities** in config, never hardcoded version numbers. When a new DeepSeek release ships, update only the model ID and capability flags in `harness.config.json`.

## 1. Capability Profiles

| Capability Flag | Meaning | Typical Routing Tier |
| :--- | :--- | :--- |
| `capability: "non_thinking"` | Direct response model without reasoning trace | `fast` (routing, extraction, formatting, JSON repair, simple SOPs) |
| `capability: "thinking_dedicated"` | Always emits reasoning trace before final output | `reasoning` (architecture, complex debugging, hard logic) |
| `capability: "thinking_toggleable"` | Single endpoint supporting an explicit thinking switch/effort param | Dynamically routed to `fast` (thinking off/low) or `reasoning` (thinking on/high) |

## 2. Parameter Sanitization Rules
- **Dedicated reasoning models (`thinking_dedicated`):** Strip sampling parameters that reasoning endpoints ignore or reject (`temperature`, `top_p`, `presence_penalty`, `frequency_penalty`, `logprobs`) before sending requests unless explicitly supported by your provider spec.
- **Non-thinking models (`non_thinking`):** Use low temperature (`0.0–0.2`) for deterministic extraction, routing, and schema repair.
- **Token ceiling (`max_tokens`):** Reasoning tokens often share or eat into the output budget. Allocate enough headroom on `reasoning` tier calls so structured JSON is never truncated mid-object.

## 3. Multi-Turn Tool Loop Contract (`reasoning_content`)
DeepSeek reasoning models enforce a strict message-history contract during tool calling:
1. **Within the same user turn (active tool loop):** Preserve and echo back the exact `reasoning_content` field on every `assistant` message that emitted `tool_calls`. Dropping it frequently triggers `HTTP 400`.
2. **Across a new user turn:** Strip `reasoning_content` from all prior turns' `assistant` messages before sending the next user prompt. Keeping old traces inflates input tokens and degrades focus.

## 4. Harness Loop Guard & Schema Gate
- **Hard step limit:** Enforce `max_steps` (default `4–5`) and `max_tool_calls` (default `6–8`) in orchestrator code—not in prompt prose. When hit, omit `tools` on the final request and inject a directive to return the best verified answer immediately.
- **Structured output gate:** Validate JSON responses against `schema.json`. On failure, run **at most 1 repair call** routed to the `fast` tier passing only the raw output and exact validator error.

## 5. Self-Hosted / Local Inference Guardrails
- Enforce a minimum quantization floor (`>= Q4` / `FP8` / `BF16`) for multi-step tool-calling skills.
- Block or warn against heavy low-bit quantizations (`Q2`/`Q3`) and small distilled checkpoints (`7B–14B`) on complex agent workflows.
