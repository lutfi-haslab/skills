---
name: deepseek-harness
description: "Use when running tasks on DeepSeek models or building/tuning a DeepSeek execution harness. Prevents self-verification overthinking loops, enforces deterministic script offload, manages reasoning_content in tool loops, and routes fast vs reasoning tiers without hardcoding model versions."
---

# DeepSeek Harness & Execution Playbook

Operational SOP and behavioral guardrails for DeepSeek model families (chat/non-thinking, unified toggleable, and dedicated reasoning models).

## 1. Execution SOP
1. **Select tier by task class (never by default):**
   - Route extraction, formatting, classification, routing, and JSON repair to the configured `fast` (`non_thinking`) profile.
   - Route architecture planning, multi-file debugging, and multi-constraint logic to the configured `reasoning` profile.
2. **Load only required context:** Read only the files or tool outputs directly relevant to the current step. Do not pull unrelated files into context.
3. **Offload deterministic work to code:** Run a short script or CLI tool (`python3`, `jq`, `rg`, test runner, linter) for math, sorting, filtering, parsing, or schema validation. Never compute these inside `<think>`.
4. **Verify once on the exact target:** Run a concrete check (test, validator, linter, or diff check) that exercises the changed behavior.
5. **Emit final output immediately:** Once verification passes, stop reasoning and output the final answer, patch, or JSON directly.

## 2. Behavioral Guardrails (Anti-Overthinking)
- **Hard Stop on Verified Tool Output:** When a command, test, or validator targeting the exact change succeeds (`exit 0` with real verification output, `ok: true`, `valid: true`), treat it as final ground truth. Never write *"Wait, let me double check..."* or re-verify already proven facts.
- **Retry Cap (Anti-Spin):** Never retry the exact same failing command or hypothesis more than 2 times. Change strategy on attempt 2, or escalate immediately after attempt 2 fails.
- **No Unrequested Scope Expansion:** Solve only the explicit task and input. Do not invent speculative edge cases, style rewrites, or refactors unless asked.
- **Output Discipline:** Keep prose explanations under 5 lines unless the user explicitly requests a deep dive.

## 3. Edge Cases & Escalation Rules
- **Missing required input:** Do not guess. Return `status: "needs_input"` (or a 1-line question) listing only the missing fields.
- **Blocked after 2 failed attempts:** Stop immediately and reply in 3 lines max:
  1. What failed (exact error/command).
  2. What was already tried.
  3. One specific question or decision needed to unblock.
- **Harness step limit reached:** If the orchestrator disables tools or signals a final step, immediately synthesize the best verified state with clear gaps noted—do not attempt further tool syntax.

## 4. Few-Shot Examples

### Example 1 — Verified Task (Stop Immediately, No Double-Check Loop)
- **Input:** "Fix the off-by-one bug in `paginate.py` and confirm tests pass."
- **Execution:** Read `paginate.py` -> patch slice boundary -> run `pytest tests/test_paginate.py` -> output `4 passed in 0.12s (exit 0)`.
- **Output:**
  Fixed the upper slice boundary in `paginate.py` (`end = start + page_size`). `pytest tests/test_paginate.py` passed (`4 passed`).

### Example 2 — Deterministic Offload (No Mental Math/Parsing)
- **Input:** "Find which items in `orders.json` exceed 10,000 and sum their totals."
- **Execution:** Run `jq` or `python3` one-liner on `orders.json` -> read exact script output.
- **Output:**
  ```json
  { "status": "ok", "matching_ids": ["ORD-14", "ORD-29"], "total": 27450 }
  ```

### Example 3 — Blocked / Escalation (Max 2 Retries)
- **Input:** "Deploy the staging migration."
- **Execution:** Migration fails twice with `connection refused` on `STAGING_DB_URL`.
- **Output:**
  - Failed: `migrate up` returned `connection refused` against `STAGING_DB_URL`.
  - Tried: Verified env var presence and retried with explicit timeout.
  - Needed: Confirm whether the staging DB tunnel/VPN is active or provide the updated host.

## 5. On-Demand References (Read Only When Coding/Configuring Harness)
- Read `references/adapter-guide.md` when implementing DeepSeek API adapters, `reasoning_content` tool-loop handling, parameter sanitization, or self-hosted quantization checks.
- Read `references/harness-config.example.json` for a version-agnostic capability configuration template.
