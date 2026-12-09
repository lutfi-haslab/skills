# Provider Adapter Specifications (DeepSeek & Zhipu GLM)

## 1. DeepSeek (`chat` / `reasoner`)
- **Tier `fast`**: `deepseek-chat` (`temperature: 0.1`, `max_tokens: 4096`). Thinking is natively off.
- **Tier `reasoning`**: `deepseek-reasoner` (`max_tokens: 8192`).
- **Tool-Calling Rule (CRITICAL)**: In multi-turn tool-calling within the **same user turn**, you **MUST** preserve `reasoning_content` on `assistant` messages (omitting it returns `HTTP 400`). Strip old `reasoning_content` when starting a **new user turn** to save input tokens.
- **Self-Hosted Guardrail**: Avoid `< Q4` quantization for structured output; warn/block small `7B–14B` distills or `Q2/Q3` quantizations that trigger loops.

## 2. Zhipu GLM (`GLM-5.x` / `Flash`)
- **Tier `fast`**: `glm-5.3-flash` with `reasoning_effort: "low"` (or `glm-5.2` / `glm-5.1` / `glm-4.7-flashx` with `thinking: { "type": "disabled" }`).
- **CRITICAL (`HTTP 400 code 1210`)**: **NEVER** send `thinking: { "type": "disabled" }` to `glm-5.3` or `glm-5.4` (always-thinking models). Always use `reasoning_effort: "low"` instead.
- **Tier `reasoning`**: `glm-5.4` with `reasoning_effort: "high"` (or `"max"` only for hardest tasks), `max_tokens <= 131072`, client timeout `300–600s`.
- **Compaction**: GLM-5.4 keeps `clear_thinking: false` by default—set a compaction threshold in the harness so input tokens do not grow exponentially.

## 3. `harness.config.json` Contract
```json
{
  "active_provider": "deepseek",
  "providers": {
    "deepseek": {
      "fast": { "model": "deepseek-chat", "temperature": 0.1, "max_tokens": 4096 },
      "reasoning": {
        "model": "deepseek-reasoner",
        "max_tokens": 8192,
        "preserve_reasoning_in_tool_loop": true,
        "strip_reasoning_on_new_user_turn": true
      }
    },
    "glm": {
      "fast": {
        "model": "glm-5.3-flash",
        "params": { "reasoning_effort": "low" },
        "legacy_disable_thinking_models": ["glm-5.2", "glm-5.1", "glm-5", "glm-4.7-flashx"]
      },
      "reasoning": {
        "model": "glm-5.4",
        "params": { "reasoning_effort": "high" },
        "max_tokens": 16384,
        "timeout_ms": 600000
      }
    }
  },
  "guardrails": {
    "default_max_steps": 4,
    "default_max_tool_calls": 5,
    "on_limit_exceeded": "force_final_answer",
    "json_repair_max_retries": 1,
    "json_repair_tier": "fast"
  }
}
```
