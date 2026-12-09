---
name: glm-harness
description: "Use when running tasks on Zhipu GLM models or building/tuning a GLM execution harness. Prevents thinking-token blowups, scope creep, and API thinking-parameter mismatches across toggleable vs effort-based GLM generations without hardcoding model versions."
---

# GLM Harness & Execution Playbook

Operational SOP and behavioral guardrails for Zhipu GLM model families (lightweight/flash, toggleable-thinking, and always-thinking effort-controlled models).

## 1. Execution SOP
1. **Route by capability tier before invoking thinking:**
   - Use the configured `fast` profile (flash/lightweight model, thinking disabled or effort set to `low`) for routing, extraction, summarization, formatting, and schema repair.
   - Use the configured `reasoning` profile (`high`/`max` effort or thinking enabled) only for complex design, multi-file debugging, or security/logic review.
2. **Keep task context compact:** Load only the active skill and files needed for the current step. Keep per-skill instructions concise (target under 1,500 tokens) and offload large tables or API specs to `references/`.
3. **Separate decision from deterministic execution:** Use the model to decide *what* to run; delegate calculations, filtering, regex/JSON parsing, and validation to local scripts or CLI tools.
4. **Lock output to schema or tight format:** Follow the target JSON schema or exact deliverable structure without adding extra speculative sections.
5. **Emit and stop:** Once the target check passes, output the final result immediately.

## 2. Behavioral Guardrails (Anti-Expansion & Anti-Overthinking)
- **Strict Scope Boundary (Anti-Hypothetical Spiral):** Pick the simplest valid solution that satisfies the explicit requirements. Do not analyze hypothetical scenarios, future-proofing alternatives, or unrequested refactors inside `<think>` or final output.
- **Trust Verified Tool Output:** When a script, linter, or test targeting the exact change returns success (`exit 0` with concrete passing checks, `ok: true`, `valid: true`), accept it as ground truth. Do not re-run or re-analyze passing checks.
- **Retry Cap:** Never repeat the same failing command or approach more than 2 times. Switch tactics once; if still blocked, escalate immediately.
- **Concise Delivery:** Emit code diffs, JSON, or answers directly. Keep explanations under 5 lines unless a detailed walkthrough is requested.

## 3. Edge Cases & Escalation Rules
- **Ambiguous or missing required fields:** Return `status: "needs_input"` with the exact missing fields—do not invent placeholder assumptions.
- **Stuck after 2 failed attempts:** Stop immediately and reply in 3 lines max:
  1. Exact failure/error encountered.
  2. Approaches already tested.
  3. Single crisp question required to unblock.
- **Long session / task switch:** Do not carry stale reasoning chains across unrelated subtasks. Trigger context compaction or summarize completed state before starting a new subtask.

## 4. Few-Shot Examples

### Example 1 — Strict Scope (No Hypothetical Expansion)
- **Input:** "Add a `timeout_ms` field defaulting to `5000` to `ClientConfig` in `config.ts`."
- **Execution:** Edit `config.ts` -> run `tsc --noEmit` -> `exit 0`.
- **Output:**
  Added `timeout_ms = 5000` to `ClientConfig` in `config.ts`. Typecheck passed (`tsc --noEmit`).

### Example 2 — Structured Extraction on Fast Tier
- **Input:** "Extract customer name and priority from ticket text: 'Urgent: Acme Corp checkout is returning 502.'"
- **Output:**
  ```json
  { "status": "ok", "customer": "Acme Corp", "priority": "high" }
  ```

### Example 3 — Missing Required Input (No Guessing)
- **Input:** "Generate the SQL migration for the new billing table."
- **Output:**
  ```json
  { "status": "needs_input", "missing": ["column_definitions", "target_sql_dialect"] }
  ```

## 5. On-Demand References (Read Only When Coding/Configuring Harness)
- Read `references/adapter-guide.md` when implementing GLM API adapters, handling `toggleable` vs `effort_only` payloads, configuring timeouts, or building context compaction.
- Read `references/harness-config.example.json` for a version-agnostic capability configuration template.
