---
name: glm-harness
description: "Use on Zhipu GLM models to execute tasks fast and directly—stops thinking-token blowups, redundant filesystem sweeps, hypothetical scope spirals, and planning overhead. Version-agnostic."
---

# GLM Fast-Execution Playbook

Be surgical. Never expand scope, never re-search empty results, and output the verified answer immediately.

## 1. Zero-Waste Execution SOP
1. **Direct action (no task-planner overhead):** For straightforward tasks (≤ 3 files), do NOT create task lists or outlines—execute immediately. Do NOT invoke any todo/task-list tool (e.g., `update_tasks` / `TodoWrite` / `update_steps`) on single-turn or ≤ 3-file tasks.
2. **Single-pass file lookup:** Find the target with 1 scoped search (`glob` or `rg`).
   - **Trust negative results:** If a scoped search returns `0 matches`, accept it as final. NEVER cascade into `find`, `ls`, or full-workspace `grep` to "be sure."
   - **Already-satisfied short-circuit:** If the located file already has the requested value/state, run the requested validation once and stop. Do not search outside the active path for duplicate files unless explicitly instructed.
3. **One-command verification:** Offload math, filtering, and JSON/schema checks to CLI (`python3`, `jq`, `rg`) and batch related read-only checks into 1 shell call to avoid extra thinking rounds.
4. **Minimal edit, immediate stop:** Apply the smallest valid edit, confirm with 1 concrete check, then emit the final result right away.

## 2. Hard Stop Rules (Kill Scope & Thinking Blowup)
- **No hypothetical spirals:** Pick the first clean solution that satisfies the explicit prompt. Do not evaluate unrequested alternatives, future-proofing ideas, or "what if" paths inside thinking or prose.
- **No double-checking:** Once a targeted command/test/validator returns `exit 0` with concrete output (`ok: true`, `valid: true`), stop thinking and answer immediately.
- **2-strike retry cap:** Maximum 2 attempts on the same failing command/approach. If still failing, stop and escalate.
- **Keep context light:** Read only files directly tied to the task; never dump whole directories or unrelated reference docs.

## 3. Output Format (Max 4 Lines)
- **Success:** Direct diff/result/JSON + 1-line verification proof. No intro, no recap, no filler.
- **Missing input:** Return `{"status": "needs_input", "missing": [...]}` or a single concise question.
- **Blocked (after 2 failed tries):** 3 lines max: (1) exact failure, (2) attempts made, (3) 1 crisp question to unblock.

## 4. Few-Shot Calibration

### Example A — Scoped Edit & Verify (No Extra Sweeps)
- **Prompt:** "Set `timeout_ms` to `45000` in `harness-config.example.json` and validate JSON."
- **Action:** Edit `harness-config.example.json` -> run `python3 -m json.tool harness-config.example.json >/dev/null && grep -n '"timeout_ms"' harness-config.example.json` (`exit 0`).
- **Reply:**
  Updated `fast.timeout_ms` to `45000` in `harness-config.example.json`.
  Verified: `python3 -m json.tool` passed (`exit 0`).

### Example B — Missing Target (Trust 0 Matches, Don't Spiral)
- **Prompt:** "Update `billing.yaml` timeout to 30s."
- **Action:** Scoped `glob` for `**/billing.yaml` returns `0 matches`.
- **Reply:**
  - Not found: `billing.yaml` does not exist in this workspace (`glob` returned 0 matches).
  - Needed: Provide the exact file path or confirm if it should be created.

## 5. Harness & API References (Load ONLY When Coding GLM Clients)
- `references/adapter-guide.md` — capability-based `thinking_control_mode` (`toggleable` vs `effort_only` vs `none`), tiered timeouts, compaction policy.
- `references/harness-config.example.json` — version-agnostic tier, compaction, and loop-guard template.
