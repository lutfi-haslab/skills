# GLM Harness Adapter Guide (Version-Agnostic)

Never branch API payload logic on hardcoded GLM version numbers. Instead, classify each configured model by its **`thinking_control_mode`** capability flag so new GLM releases work by editing config alone.

## 1. Capability Profiles (`thinking_control_mode`)

| `thinking_control_mode` | API Contract | `fast` Tier Payload | `reasoning` Tier Payload | Hard Guardrail |
| :--- | :--- | :--- | :--- | :--- |
| **`toggleable`** | Supports explicit boolean/type switch | `{ "thinking": { "type": "disabled" } }` | `{ "thinking": { "type": "enabled" } }` | Always send `disabled` on routine tasks to avoid unnecessary reasoning latency. |
| **`effort_only`** | Always-thinking model controlled by effort level | `{ "reasoning_effort": "low" }` | `{ "reasoning_effort": "high" }` (use `"max"` sparingly) | **NEVER** send `thinking: { "type": "disabled" }`—triggers API `HTTP 400` validation error. |
| **`none`** | Pure non-thinking / fast endpoint | *(omit thinking params)* | *(not used for reasoning tier)* | Do not send `thinking` or `reasoning_effort` fields. |

## 2. Timeout & Token Budgeting
- **Tiered HTTP timeouts:** `fast` tier `30–60s`; `reasoning` tier `300–600s` (prevents premature socket resets during deep thinking).
- **Explicit effort required:** Never leave effort unset on `effort_only` flagship models for trivial requests—default thinking budgets can expand past 10,000 tokens.

## 3. Multi-Turn Reasoning & Compaction Policy
1. **Within an active coding/debugging subtask:** Preserve `reasoning_content` across tool calls so the model keeps continuity.
2. **At task boundaries or context threshold (50–60% of session budget):** Run a compaction pass on `fast` tier to summarize completed steps, changed files, and active decisions, and drop historical `reasoning_content`.

## 4. Harness Loop Guard & Schema Gate
- Enforce `max_steps` (default `4–5`) and `max_tool_calls` (default `6–8`) inside harness code. On limit breach, strip tool definitions and force a final best-effort synthesis.
- Validate structured responses against `schema.json` with at most `1` repair call on `fast` tier.
