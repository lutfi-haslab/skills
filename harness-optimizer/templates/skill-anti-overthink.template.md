---
name: <skill-name>
description: "<1 crisp sentence: when to use this skill and what output it produces.>"
model_tier: fast                    # fast | reasoning
max_steps: 4                        # Enforced by thin harness
output_format: json                 # json | markdown
schema_path: ./schema.json
scripts:
  - ./scripts/validate.py
provider_overrides:
  deepseek:
    thinking: false                 # true only when model_tier: reasoning
  glm:
    reasoning_effort: low           # low | high | max (safe for GLM-5.3/5.4)
---

# Goal
[Max 2 sentences describing the exact target output.]

# Execution SOP
1. Read input and check required fields (`a`, `b`, `c`).
2. Run `./scripts/validate.py` for deterministic math, filtering, or validation. Never compute manually in reasoning.
3. Format the final decision according to `schema.json`.

# Edge Cases & Stop Rules
- If required fields are missing: immediately return `{"status": "needs_input", "missing": [...]}` without guessing.
- **Stop Rule (DeepSeek & GLM):** If `validate.py` returns `"valid": true`, immediately emit the final output. Do NOT re-verify, rewrite premises, or explore hypotheticals outside the input.

# Few-Shot Examples

## Example 1 — Normal Case
Input: `{ "item": "invoice-01", "amount": 150000 }`
Output:
```json
{ "status": "ok", "decision": "approve", "reason": "Within normal threshold." }
```

## Example 2 — Missing Input
Input: `{ "item": "invoice-02" }`
Output:
```json
{ "status": "needs_input", "missing": ["amount"] }
```

## Example 3 — Rejected / Boundary
Input: `{ "item": "invoice-03", "amount": -500 }`
Output:
```json
{ "status": "rejected", "reason": "Invalid amount per validate.py." }
```
