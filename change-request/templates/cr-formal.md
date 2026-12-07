# CR-YYYY.MM-<DOMAIN>-<NN>: <Title>

## 1. Peran & Mandat
- **Role**: <e.g., Principal Security / Systems Engineer>
- **Mandate**: <Exact objective, scope, and authority>

## 2. Aturan Ketat (Non-Negotiable)
- **EVIDENCE-FIRST**: Every fix must have a concrete PoC/test that **fails before** and **passes after**.
- **FIX AT THE ROOT**: No band-aids or symptom suppression.
- **CODE HYGIENE**: Keep files modular (e.g., `<= 400` lines/file where applicable), zero dead code, zero unrequested edits.

## 3. Workstream Berurutan
- **`<DOMAIN>-01`**: <Workstream title, target files, acceptance criteria>
- **`<DOMAIN>-02`**: <Workstream title, target files, acceptance criteria>

## 4. Permanent Regression Gate
- **Script / CI Check**: `<e.g., scripts/check_sec.sh or CI job>` — must fail on regression and pass on clean tree.

## 5. Deliverable Akhir
- [ ] All workstreams `<DOMAIN>-01..NN` verified with real command output
- [ ] Tracking updated (`.kanban/kanban.md`, `docs/KANBAN.md`, `docs/REPORT.md`, or `.forge/board_tasks.json`)
- [ ] `/review` passed
